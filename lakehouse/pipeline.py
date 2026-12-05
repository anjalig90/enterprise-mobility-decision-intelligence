"""Portable Spark/Delta batch pipeline; local paths or Databricks volume paths."""
import argparse
from pyspark.sql import SparkSession, functions as F
def run(spark, source, root, month, limit=None):
    if not __import__('re').fullmatch(r'20\d{2}-(0[1-9]|1[0-2])',month):
        raise ValueError('Invalid source month')
    raw=spark.read.parquet(source)
    if limit is not None:
        raw=raw.limit(limit)
    bronze=raw.withColumn('source_month',F.lit(month))
    def write(df,name):
        path=f'{root}/{name}'
        df.write.format('delta').mode('overwrite').option('replaceWhere',f"source_month = '{month}'").partitionBy('source_month').save(path)
        return spark.read.format('delta').load(path).where(F.col('source_month')==month)
    bronze=write(bronze,'bronze')
    silver=bronze.withColumn('invalid_wait',F.col('pickup_datetime')<F.col('request_datetime')).withColumn('wait_minutes',F.when(F.col('pickup_datetime')>=F.col('request_datetime'),(F.col('pickup_datetime').cast('long')-F.col('request_datetime').cast('long'))/60)).withColumn('invalid_distance',F.col('trip_miles')<=0).withColumn('negative_fare',F.col('base_passenger_fare')<0).withColumn('service_date',F.to_date('pickup_datetime')).withColumn('fare_decimal',F.col('base_passenger_fare').cast('decimal(20,2)')).withColumn('pay_decimal',F.col('driver_pay').cast('decimal(20,2)'))
    silver=write(silver,'silver')
    gold=silver.groupBy('source_month','service_date','hvfhs_license_num','PULocationID').agg(F.count('*').alias('trips'),F.sum('fare_decimal').alias('base_fare'),F.sum('pay_decimal').alias('driver_pay'),F.sum('wait_minutes').alias('wait_sum'),F.count('wait_minutes').alias('wait_count'))
    gold=write(gold,'gold')
    n=bronze.count()
    assert n==silver.count()==gold.agg(F.sum('trips')).first()[0]
    assert silver.agg(F.sum('fare_decimal')).first()[0]==gold.agg(F.sum('base_fare')).first()[0]
    print(f'RECONCILED bronze={n} silver={n} gold_trips={n}')
    gold.groupBy('hvfhs_license_num').agg(F.sum('trips'),F.sum('base_fare'),F.sum('driver_pay')).show()
    return n
if __name__=='__main__':
    from delta import configure_spark_with_delta_pip
    p=argparse.ArgumentParser()
    p.add_argument('--source',required=True)
    p.add_argument('--root',required=True)
    p.add_argument('--month',required=True)
    p.add_argument('--limit',type=int)
    a=p.parse_args()
    builder=SparkSession.builder.master('local[2]').appName('mobility-lakehouse').config('spark.sql.extensions','io.delta.sql.DeltaSparkSessionExtension').config('spark.sql.catalog.spark_catalog','org.apache.spark.sql.delta.catalog.DeltaCatalog').config('spark.sql.shuffle.partitions','8').config('spark.sql.session.timeZone','America/New_York')
    spark=configure_spark_with_delta_pip(builder).getOrCreate()
    try: run(spark,a.source,a.root,a.month,a.limit)
    finally: spark.stop()
