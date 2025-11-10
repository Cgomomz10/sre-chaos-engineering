#!/bin/bash
echo "=== Multi-Failure Chaos: Pod Deletion + Memory Pressure ==="
echo "Duration: ~60 seconds, running in parallel"
echo ""

for i in {1..4}; do
    PODS=($(kubectl get pods -l app=chaos-target-app -o jsonpath='{.items[*].metadata.name}'))

    # Pod Deletion - delete one pod
    if [ ${#PODS[@]} -ge 1 ]; then
        echo "[$(date '+%H:%M:%S')] Round $i: Deleting pod ${PODS[0]}"
        kubectl delete pod "${PODS[0]}" --grace-period=0
    fi

    # Memory Pressure Simulation - delete another pod
    if [ ${#PODS[@]} -ge 2 ]; then
        echo "[$(date '+%H:%M:%S')] Round $i: Simulating memory pressure by deleting ${PODS[1]}"
        kubectl delete pod "${PODS[1]}" --grace-period=0
    fi

    echo "Waiting 15 seconds..."
    sleep 15
done

echo "Multi-chaos completed at: $(date)"
