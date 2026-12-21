from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("test_delta").getOrCreate()

path = "s3a://bronze/_test/delta_test"

spark.range(10).write.format("delta").mode("overwrite").save(path)

df = spark.read.format("delta").load(path)
print("BROJ REDOVA:", df.count())
df.show()

spark.stop()