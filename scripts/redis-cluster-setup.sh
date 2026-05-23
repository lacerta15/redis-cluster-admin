#!/bin/bash
# Setup Redis Cluster (3 masters + 3 replicas)
NODES=(
    "10.0.1.10:7001"
    "10.0.1.11:7002"
    "10.0.1.12:7003"
    "10.0.1.10:7004"
    "10.0.1.11:7005"
    "10.0.1.12:7006"
)

echo "Creating Redis Cluster..."
redis-cli --cluster create ${NODES[@]} --cluster-replicas 1 --cluster-yes

echo "Cluster info:"
redis-cli -h 10.0.1.10 -p 7001 cluster info
