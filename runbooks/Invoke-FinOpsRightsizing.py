"""FinOps rightsizing & PublicIP governance analyzer for dual-region India & USA 3-tier VMs."""
from __future__ import annotations

import argparse
import json
import pathlib
from dataclasses import dataclass

DOWNSIZE_MAP = {
    "Standard_D4s_v5": "Standard_D2s_v5",
    "Standard_E4s_v5": "Standard_E2s_v5",
}


@dataclass
class Recommendation:
    region: str
    vm_name: str
    tier: str
    finding_type: str
    detail: str


def analyze_inventory(inventory_path: pathlib.Path, cpu_threshold: float) -> list[Recommendation]:
    data = json.loads(inventory_path.read_text(encoding="utf-8"))
    recommendations: list[Recommendation] = []

    for region in data.get("regions", []):
        region_name = region["name"]
        for vm in region.get("vms", []):
            if vm.get("has_public_ip", False):
                recommendations.append(
                    Recommendation(
                        region=region_name,
                        vm_name=vm["name"],
                        tier=vm["tier"],
                        finding_type="SECURITY_PUBLIC_IP",
                        detail="Detach direct VM PublicIP and enforce access via Azure Bastion / AppGW WAF.",
                    )
                )
            avg_cpu = float(vm.get("avg_cpu_pct", 0.0))
            sku = vm["sku"]
            if avg_cpu < cpu_threshold and sku in DOWNSIZE_MAP:
                recommendations.append(
                    Recommendation(
                        region=region_name,
                        vm_name=vm["name"],
                        tier=vm["tier"],
                        finding_type="FINOPS_RIGHTSIZE",
                        detail=f"Avg CPU {avg_cpu:.1f}% < {cpu_threshold:.1f}%; rightsize {sku} -> {DOWNSIZE_MAP[sku]}.",
                    )
                )

    return recommendations


def main() -> int:
    parser = argparse.ArgumentParser(description="Analyze FinOps rightsizing across India & USA VMs.")
    parser.add_argument("--inventory", required=True, help="Path to inventory JSON")
    parser.add_argument("--cpu-threshold", type=float, default=25.0, help="Underutilization CPU threshold percent")
    args = parser.parse_args()

    findings = analyze_inventory(pathlib.Path(args.inventory), args.cpu_threshold)
    for item in findings:
        print(f"[{item.finding_type}] ({item.region} | {item.tier}) {item.vm_name}: {item.detail}")

    print(f"Total recommendations generated: {len(findings)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
