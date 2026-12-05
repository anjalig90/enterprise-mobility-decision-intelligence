import argparse
import hashlib
from pathlib import Path
import pyarrow.parquet as pq
import psycopg

def load(path, month, limit, dsn):
    with open(path,'rb') as f:
        digest=hashlib.file_digest(f,'sha256').hexdigest()
    pf=pq.ParquetFile(path)
    with psycopg.connect(dsn) as conn:
        with conn.cursor() as cur:
            cur.execute("INSERT INTO mobility.ingestion_batch(source_month,source_sha256) VALUES (%s,%s) ON CONFLICT(source_sha256) DO NOTHING",(month+'-01',digest))
            cur.execute("SELECT batch_id FROM mobility.ingestion_batch WHERE source_sha256=%s FOR UPDATE",(digest,))
            batch_id=cur.fetchone()[0]
            cur.execute("SELECT count(*) FROM mobility.trip WHERE batch_id=%s",(batch_id,))
            existing=cur.fetchone()[0]
            if existing:
                if existing!=min(limit,pf.metadata.num_rows):
                    raise ValueError("Existing batch has different row count; use a fresh database or explicit reload")
                print(f"Already loaded: {existing}")
                return
            columns=['hvfhs_license_num','PULocationID','DOLocationID','request_datetime','pickup_datetime','dropoff_datetime','trip_miles','base_passenger_fare','driver_pay']
            n=0
            for b in pf.iter_batches(batch_size=50000,columns=columns):
                b=b.slice(0,min(b.num_rows,limit-n))
                rows=list(zip(*(c.to_pylist() for c in b.columns)))
                providers={(x[0],) for x in rows if x[0] is not None}
                zones={(z,) for x in rows for z in x[1:3] if z is not None}
                cur.executemany("INSERT INTO mobility.provider VALUES (%s) ON CONFLICT DO NOTHING",providers)
                cur.executemany("INSERT INTO mobility.zone VALUES (%s) ON CONFLICT DO NOTHING",zones)
                with cur.copy("COPY mobility.trip(batch_id,source_row,provider_code,pickup_zone,dropoff_zone,requested_at,pickup_at,dropoff_at,miles,base_fare,driver_pay) FROM STDIN") as cp:
                    for row in rows:
                        cp.write_row((batch_id,n,*row))
                        n+=1
                if n>=limit: break
            cur.execute("SELECT count(*) FROM mobility.trip WHERE batch_id=%s",(batch_id,))
            assert cur.fetchone()[0]==n==min(limit,pf.metadata.num_rows)
            print(f"Loaded and reconciled {n} rows")
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--month',required=True)
    p.add_argument('--limit',type=int,default=1000000)
    p.add_argument('--dsn',required=True)
    a=p.parse_args()
    if a.limit<=0: p.error('limit must be positive')
    load(Path('data')/f'fhvhv_{a.month}.parquet',a.month,a.limit,a.dsn)
