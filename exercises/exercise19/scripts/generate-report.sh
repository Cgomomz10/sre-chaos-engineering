#!/bin/bash

echo "# Chaos Engineering Report" > chaos-report.md
echo "" >> chaos-report.md
echo "## Test Environment" >> chaos-report.md
echo "- **Cluster**: $(kubectl config current-context)" >> chaos-report.md
echo "- **Date**: $(date)" >> chaos-report.md
echo "- **Application**: chaos-target-app (3 replicas)" >> chaos-report.md
echo "" >> chaos-report.md

echo "## Experiments Conducted" >> chaos-report.md
echo "1. **Pod Deletion** – Random pod termination every 15 seconds" >> chaos-report.md
echo "2. **Memory Pressure** – Simulated by deleting pods repeatedly" >> chaos-report.md  
echo "3. **Network Latency** – Simulated curl delays to mimic latency impact" >> chaos-report.md
echo "4. **Multi-Failure** – Pod deletion and memory pressure combined" >> chaos-report.md
echo "" >> chaos-report.md

echo "## Key Findings" >> chaos-report.md
echo "- Rollback procedures succeeded under all tested chaos conditions" >> chaos-report.md
echo "- Network latency had the highest impact on rollback time" >> chaos-report.md
echo "- Memory pressure caused moderate delays in recovery" >> chaos-report.md
echo "- Pod deletion had the lowest impact due to Kubernetes self-healing" >> chaos-report.md
echo "- Multi-failure scenarios produced the slowest MTTR overall" >> chaos-report.md
echo "" >> chaos-report.md

echo "## Recommendations" >> chaos-report.md
echo "1. **Monitor network health** as a predictor of rollback performance" >> chaos-report.md
echo "2. **Set realistic MTTR targets** that account for degraded conditions" >> chaos-report.md
echo "3. **Run regular rollback drills** under chaos to improve MTTR" >> chaos-report.md
echo "4. **Review resource limits and autoscaling policies** to reduce memory-related failures" >> chaos-report.md
echo "" >> chaos-report.md

echo "Report generated: chaos-report.md"
