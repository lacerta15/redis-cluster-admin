#!/bin/bash
# Redis monitoring — memory, connections, ops/sec
HOST="${REDIS_HOST:-localhost}"
PORT="${REDIS_PORT:-6379}"
AUTH="${REDIS_AUTH:-}"

redis_cmd() {
    if [ -n "$AUTH" ]; then
        redis-cli -h "$HOST" -p "$PORT" -a "$AUTH" "$@" 2>/dev/null
    else
        redis-cli -h "$HOST" -p "$PORT" "$@" 2>/dev/null
    fi
}

echo "=== Redis Status: $HOST:$PORT ==="
echo "--- Memory ---"
redis_cmd INFO memory | grep -E "used_memory_human|maxmemory_human|mem_fragmentation_ratio"
echo ""
echo "--- Connections ---"
redis_cmd INFO clients | grep -E "connected_clients|blocked_clients"
echo ""
echo "--- Stats ---"
redis_cmd INFO stats | grep -E "instantaneous_ops_per_sec|total_commands_processed|keyspace_hits|keyspace_misses"
echo ""
echo "--- Keyspace ---"
redis_cmd INFO keyspace
