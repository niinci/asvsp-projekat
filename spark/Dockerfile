FROM apache/spark:4.0.2-scala2.13-java17-python3-ubuntu

USER root

ARG DELTA_VERSION=4.0.1
ARG HADOOP_AWS_VERSION=3.4.1
ARG AWS_SDK_VERSION=2.24.6
ARG MAVEN=https://repo1.maven.org/maven2

# Delta Lake
ADD --chmod=644 ${MAVEN}/io/delta/delta-spark_2.13/${DELTA_VERSION}/delta-spark_2.13-${DELTA_VERSION}.jar /opt/spark/jars/
ADD --chmod=644 ${MAVEN}/io/delta/delta-storage/${DELTA_VERSION}/delta-storage-${DELTA_VERSION}.jar /opt/spark/jars/

# S3A
ADD --chmod=644 ${MAVEN}/org/apache/hadoop/hadoop-aws/${HADOOP_AWS_VERSION}/hadoop-aws-${HADOOP_AWS_VERSION}.jar /opt/spark/jars/
ADD --chmod=644 ${MAVEN}/software/amazon/awssdk/bundle/${AWS_SDK_VERSION}/bundle-${AWS_SDK_VERSION}.jar /opt/spark/jars/

COPY conf/spark-defaults.conf /opt/spark/conf/spark-defaults.conf

USER spark