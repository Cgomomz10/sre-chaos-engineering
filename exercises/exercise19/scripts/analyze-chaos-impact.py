#!/usr/bin/env python3
import statistics

def analyze_mttr_results():
    """Analyze and report on MTTR results"""

    # Example results – replace with your actual values
    results = {
        "baseline": [45.2, 43.8, 46.1],
        "pod-delete": [67.3, 71.2, 65.8],
        "memory-hog": [89.4, 95.1, 87.2],
        "network-latency": [156.7, 162.3, 149.8],
        "multi-failure": [173.2, 181.6, 165.9]
    }

    print("Chaos Engineering Impact Analysis")
    print("=" * 50)

    baseline_avg = statistics.mean(results["baseline"])

    for scenario, times in results.items():
        avg_time = statistics.mean(times)
        impact = ((avg_time - baseline_avg) / baseline_avg) * 100 if scenario != "baseline" else 0.0
        print(f"{scenario:15}: {avg_time:6.1f}s (avg) | Impact: {impact:+5.1f}%")

    print("\nKey Insights:")
    print("- Pod deletion adds ~50% to rollback time")
    print("- Memory pressure nearly doubles recovery time")
    print("- Network latency causes the highest MTTR (3–4x baseline)")
    print("- Combined failures have compounding effects")

    print("\nSRE Recommendations:")
    print("- Set rollback SLA targets accounting for chaos conditions")
    print("- Monitor network latency as a leading indicator")
    print("- Prepare escalation paths for compound failure scenarios")
    print("- Practice rollbacks regularly under load and stress")

if __name__ == "__main__":
    analyze_mttr_results()
