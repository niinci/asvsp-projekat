#!/bin/sh
set -e
MC=$(command -v mc || command -v mcli)
$MC alias set local http://minio:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"
$MC mb --ignore-existing local/bronze
$MC mb --ignore-existing local/silver
$MC mb --ignore-existing local/gold
echo "Bucket-i."
