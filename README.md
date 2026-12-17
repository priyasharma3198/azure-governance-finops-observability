<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=32,45,2,12&height=160&section=header&text=Azure%20Governance%2C%20FinOps%20%26%20Observability&fontSize=30&fontAlignY=40&desc=Policy-as-Code%2C%20Compliance%20Audits%2C%20Azure%20Monitor%20KQL%20%26%20VM%20Rightsizing&descFontSize=15&descAlignY=64&font=Outfit" width="100%" alt="Governance FinOps Banner" />

[![Azure Policy](https://img.shields.io/badge/Azure_Policy-Governance_As_Code-7C3AED?style=for-the-badge&logo=microsoftazure&logoColor=white)](policies/)
[![FinOps](https://img.shields.io/badge/FinOps-VM_Rightsizing-059669?style=for-the-badge&logo=python&logoColor=white)](runbooks/Invoke-FinOpsRightsizing.py)
[![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-KQL_Observability-0284C7?style=for-the-badge&logo=prometheus&logoColor=white)](runbooks/Collect-ObservabilitySnapshot.ps1)
[![Compliance](https://img.shields.io/badge/PowerShell-Security_Auditing-D97706?style=for-the-badge&logo=powershell&logoColor=white)](runbooks/Audit-HldCompliance.ps1)
[![License: MIT](https://img.shields.io/badge/License-MIT-0D9488?style=for-the-badge)](LICENSE)

</div>

---

## 💡 What This Project Does (In Simple Words)

Building a cloud environment is only half the job—**keeping it secure, visible, and cost-efficient every day** is what separates great operations from outages and surprise cloud bills. This repository acts as an automated **Cloud Security Guard, Telemetry Collector, and Cost Optimizer**:

- **Stops Mistakes Automatically (`policies/`):** Azure Policy JSON rules block direct VM Public IPs, require NSGs on every subnet, and enforce HTTPS/TLS 1.2 on Storage Accounts.
- **Watches Logs & Attacks (`Collect-ObservabilitySnapshot.ps1`):** Ready-to-run Azure Monitor KQL queries inspect **WAF blocks, Firewall denies, and Bastion admin logins**.
- **Cuts Wasted Spend (`Invoke-FinOpsRightsizing.py`):** Scans India & USA VMs to spot underused servers and recommend smaller, cheaper VM sizes.

---

## 🔁 Governance, Observability & FinOps Loop

```mermaid
flowchart TD
    Policy["📜 Azure Policy Rules\n(Require Subnet NSG, Deny VM PublicIP, Storage TLS 1.2)"] --> Audit["🔍 Audit-HldCompliance.ps1\n(Checks Live NICs & Subnets)"]
    Monitor["📊 Azure Monitor & Log Analytics\n(WAF, Firewall & Bastion Logs)"] --> Snapshot["📡 Collect-ObservabilitySnapshot.ps1\n(Runs KQL Health Queries)"]
    Inventory["🖥️ Dual-Region VM Inventory\n(India + USA 3-Tier VMs)"] --> FinOps["💰 Invoke-FinOpsRightsizing.py\n(Finds Oversized VMs & PublicIPs)"]
    Audit --> Report["📋 Actionable Security & Cost Report"]
    Snapshot --> Report
    FinOps --> Report

    style Policy fill:#7C3AED,stroke:#DDD6FE,color:#ffffff
    style Monitor fill:#0284C7,stroke:#7DD3FC,color:#ffffff
    style Inventory fill:#0D9488,stroke:#99F6E4,color:#ffffff
    style Audit fill:#D97706,stroke:#FDE68A,color:#ffffff
    style Snapshot fill:#2563EB,stroke:#BFDBFE,color:#ffffff
    style FinOps fill:#059669,stroke:#A7F3D0,color:#ffffff
    style Report fill:#E11D48,stroke:#FDA4AF,color:#ffffff
```

---

## 🧩 Included Policies & Automation Runbooks

| File | Category | What It Checks / Automates |
| :--- | :--- | :--- |
| `policies/deny-vm-public-ip.json` | **Governance** | Prevents VMs from getting direct public IPs (enforces Bastion & AppGW WAF) |
| `policies/require-subnet-nsg.json` | **Governance** | Ensures Frontend, Backend & Database subnets always have an NSG attached |
| `policies/require-storage-security.json` | **Governance** | Enforces TLS 1.2 minimum and blocks anonymous public blob access |
| `runbooks/Audit-HldCompliance.ps1` | **Security Audit** | Audits regional NIC PublicIP exposure and subnet NSG compliance |
| `runbooks/Collect-ObservabilitySnapshot.ps1` | **Observability** | Runs Azure Monitor KQL queries for AppGW WAF, Firewall & Bastion sessions |
| `runbooks/Invoke-FinOpsRightsizing.py` | **FinOps** | Evaluates CPU utilization across India & USA VMs to recommend rightsizing |

---

## 📂 Repository Structure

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

## 🚀 Quick-Start Commands

```bash
# 1. Run FinOps rightsizing & PublicIP audit against dual-region inventory
python runbooks/Invoke-FinOpsRightsizing.py --inventory config/sample-inventory.json --cpu-threshold 25

# 2. Dry-run PowerShell compliance & Azure Monitor KQL observability runbooks
powershell -ExecutionPolicy Bypass -File runbooks/Audit-HldCompliance.ps1 -DryRun
powershell -ExecutionPolicy Bypass -File runbooks/Collect-ObservabilitySnapshot.ps1 -DryRun
```
