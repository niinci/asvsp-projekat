#!/bin/sh
set -e
KT=/opt/kafka/bin/kafka-topics.sh

for t in meteo_events seismic_events; do
  $KT --bootstrap-server kafka:9092 --create --if-not-exists \
      --topic "$t" --partitions 3 --replication-factor 1 \
      --config retention.ms=604800000
done

$KT --bootstrap-server kafka:9092 --list
echo "Topici spremni."