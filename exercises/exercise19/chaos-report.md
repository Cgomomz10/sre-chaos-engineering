# Chaos Engineering Report

## Test Environment
- **Cluster**: minikube
- **Date**: Mon Nov 10 17:08:27 CST 2025
- **Application**: chaos-target-app (3 replicas)

## Experiments Conducted
1. **Pod Deletion** – Random pod termination every 15 seconds
2. **Memory Pressure** – Simulated by deleting pods repeatedly
3. **Network Latency** – Simulated curl delays to mimic latency impact
4. **Multi-Failure** – Pod deletion and memory pressure combined

## Key Findings
- Rollback procedures succeeded under all tested chaos conditions
- Network latency had the highest impact on rollback time
- Memory pressure caused moderate delays in recovery
- Pod deletion had the lowest impact due to Kubernetes self-healing
- Multi-failure scenarios produced the slowest MTTR overall

## Recommendations
1. **Monitor network health** as a predictor of rollback performance
2. **Set realistic MTTR targets** that account for degraded conditions
3. **Run regular rollback drills** under chaos to improve MTTR
4. **Review resource limits and autoscaling policies** to reduce memory-related failures

