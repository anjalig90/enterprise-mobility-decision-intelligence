import argparse
import hashlib
import json
import re
import urllib.request
from pathlib import Path
import pyarrow.parquet as pq

def source_url(month):
    if not re.fullmatch(r'20\d{2}-(0[1-9]|1[0-2])', month):
        raise ValueError('Expected YYYY-MM')
    return f'https://d37ci6vzurychx.cloudfront.net/trip-data/fhvhv_tripdata_{month}.parquet'

def profile(path, limit):
    if limit <= 0:
        raise ValueError('limit must be positive')
    pf = pq.ParquetFile(path)
    required = {'pickup_datetime', 'dropoff_datetime', 'base_passenger_fare', 'driver_pay', 'hvfhs_license_num'}
    missing = required - set(pf.schema_arrow.names)
    if missing:
        raise ValueError(f'Missing columns: {sorted(missing)}')
    counts = dict.fromkeys(pf.schema_arrow.names, 0)
    processed = 0
    for batch in pf.iter_batches(batch_size=65536):
        batch = batch.slice(0, min(batch.num_rows, limit-processed))
        for name, col in zip(batch.schema.names, batch.columns):
            counts[name] += col.null_count
        processed += batch.num_rows
        if processed >= limit:
            break
    return {'source_rows': pf.metadata.num_rows, 'profiled_rows': processed, 'null_counts': counts, 'schema': str(pf.schema_arrow)}

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--month', required=True)
    p.add_argument('--limit', type=int, default=1000000)
    a = p.parse_args()
    url = source_url(a.month)
    path = Path('data') / f'fhvhv_{a.month}.parquet'
    path.parent.mkdir(exist_ok=True)
    if not path.exists():
        temp = path.with_suffix('.part')
        urllib.request.urlretrieve(url, temp)
        pq.ParquetFile(temp)
        temp.replace(path)
    with path.open('rb') as f:
        digest = hashlib.file_digest(f, 'sha256').hexdigest()
    result = dict(profile(path, a.limit), source_url=url, sha256=digest, bytes=path.stat().st_size)
    out = Path('reports') / f'profile_{a.month}.json'
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(result, indent=2))
    print(json.dumps(result, indent=2))

if __name__ == '__main__':
    main()
