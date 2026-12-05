import pytest
import pyarrow as pa
import pyarrow.parquet as pq
from src.ingest import source_url, profile

def test_url():
    assert source_url('2024-01').endswith('fhvhv_tripdata_2024-01.parquet')
    with pytest.raises(ValueError):
        source_url('2024-13')

def test_profile(tmp_path):
    p = tmp_path / 'sample.parquet'
    pq.write_table(pa.table({'pickup_datetime':[1,2,3], 'dropoff_datetime':[2,3,4], 'base_passenger_fare':[10.,None,30.], 'driver_pay':[8.,9.,10.], 'hvfhs_license_num':['a','a','b']}), p)
    result = profile(p,2)
    assert result['source_rows']==3
    assert result['profiled_rows']==2
    assert result['null_counts']['base_passenger_fare']==1
