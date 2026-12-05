"""Download and aggregate complete monthly files in bounded memory."""
import argparse, json
from pathlib import Path
from collections import defaultdict
import pyarrow.parquet as pq
from src.ingest import source_url
from urllib.request import urlretrieve
def run(months, root):
    root=Path(root); root.mkdir(parents=True,exist_ok=True)
    for month in months:
        path=root/f'{month}.parquet'
        if not path.exists():
            temp=path.with_suffix('.part')
            urlretrieve(source_url(month),temp)
            pq.ParquetFile(temp)
            temp.rename(path)
        pf=pq.ParquetFile(path)
        totals=defaultdict(lambda:[0,0,0,0,0])
        for batch in pf.iter_batches(batch_size=100000,columns=['pickup_datetime','hvfhs_license_num','base_passenger_fare','driver_pay']):
            for dt,provider,fare,pay in zip(*(c.to_pylist() for c in batch.columns)):
                key=(str(dt.date()) if dt else 'unknown',provider or 'unknown')
                a=totals[key]; a[0]+=1
                if fare is not None: a[1]+=round(fare*100); a[3]+=1
                if pay is not None: a[2]+=round(pay*100); a[4]+=1
        assert sum(a[0] for a in totals.values())==pf.metadata.num_rows
        out={'month':month,'source_rows':pf.metadata.num_rows,'daily':[dict(date=k[0],provider=k[1],trips=a[0],base_fare_cents=a[1],driver_pay_cents=a[2],fare_count=a[3],pay_count=a[4]) for k,a in sorted(totals.items())]}
        (root/f'{month}.json').write_text(json.dumps(out,indent=2))
        print(month,pf.metadata.num_rows,flush=True)
        path.unlink()
if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--months',nargs='+',required=True); p.add_argument('--root',default='historical')
    a=p.parse_args(); run(a.months,a.root)
