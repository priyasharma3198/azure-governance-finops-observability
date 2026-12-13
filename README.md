# Azure Governance, FinOps & Observability Runbooks

[![Azure Policy](https://img.shields.io/badge/Azure_Policy-Governance_As_Code-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](policies/)
[![FinOps](https://img.shields.io/badge/FinOps-VM_Rightsizing-00D2FF?style=for-the-badge&logo=python&logoColor=white)](runbooks/Invoke-FinOpsRightsizing.py)
[![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-KQL_Observability-A78BFA?style=for-the-badge&logo=prometheus&logoColor=white)](runbooks/Collect-ObservabilitySnapshot.ps1)
[![License: MIT](https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge)](LICENSE)

Governance-as-Code **Azure Policy** definitions alongside **PowerShell** and **Python** automation runbooks tailored to the **India & USA Dual-Region Azure HLD** (NSG subnet enforcement, direct VM PublicIP governance, Azure Bastion audit logging, WAF/Firewall Azure Monitor KQL queries, Storage Account TLS 1.2 enforcement, and multi-region VM FinOps rightsizing).

---

## Governance & Observability Loop

```mermaid
flowchart TD
    Policy["Azure Policy Definitions (NSG, No-VM-PublicIP, Storage TLS 1.2)"] --> Audit["Audit-HldCompliance.ps1"]
    Monitor["Azure Monitor & Log Analytics (WAF, Firewall, Bastion Logs)"] --> Snapshot["Collect-ObservabilitySnapshot.ps1"]
    Inventory["Dual-Region VM Inventory (India + USA)"] --> FinOps["Invoke-FinOpsRightsizing.py"]
    Audit --> Report["Compliance & Remediation Actions"]
    Snapshot --> Report
    FinOps --> Report
```

---

## Repository Structure

```text
azure-governance-finops-observability/
├── .gitignore
├── LICENSE
├── README.md
├── config/
│   └── sample-inventory.json                # Sample India + USA 3-tier VM inventory
├── policies/
│   ├── deny-vm-public-ip.json               # Enforce Bastion/AppGW over direct VM PublicIP
│   ├── require-subnet-nsg.json              # Enforce NSGs on Frontend, Backend, Database subnets
│   └── require-storage-security.json        # Enforce TLS 1.2 & block public blob access
└── runbooks/
    ├── Audit-HldCompliance.ps1              # Regional NIC PublicIP & control compliance audit
    ├── Collect-ObservabilitySnapshot.ps1    # KQL queries for WAF, Firewall & Bastion logs
    └── Invoke-FinOpsRightsizing.py          # Underutilized VM SKU rightsizing & PublicIP flags
```

---

## Quick-Start Commands

```bash
# 1. Run FinOps rightsizing & PublicIP audit against dual-region inventory
python runbooks/Invoke-FinOpsRightsizing.py --inventory config/sample-inventory.json --cpu-threshold 25

# 2. Dry-run PowerShell compliance & Azure Monitor KQL observability runbooks
powershell -ExecutionPolicy Bypass -File runbooks/Audit-HldCompliance.ps1 -DryRun
powershell -ExecutionPolicy Bypass -File runbooks/Collect-ObservabilitySnapshot.ps1 -DryRun
```
