# Enterprise E-Portfolio Architecture, Linux Hardening & Make-or-Buy TCO Study

[![System](https://img.shields.io/badge/Stack-Ubuntu%20Linux%20%7C%20Apache2%20%7C%20PHP%208.3%20%7C%20PostgreSQL%20%7C%20VPN-0F2C59?style=flat-square)](#)
[![Decision](https://img.shields.io/badge/Make--or--Buy%20Winner-BayernCloud%20SaaS%20(84%2F100%20pts)-059669?style=flat-square)](#)

Sanitized architectural reference, automated Linux deployment baseline, German-locale CSV user-provisioning converter, and weighted **Make-or-Buy Total Cost of Ownership (TCO)** evaluation for deploying the **Mahara** platform across up to 5,000+ university users at **Landshut University of Applied Sciences** *(all institutional hostnames, IPs, and credentials strictly redacted)*.

![Mahara Make-or-Buy Scorecard and TCO](assets/mahara_tco_scorecard.png)

## 5-Layer Segmented System Architecture
```mermaid
flowchart TD
    Client["1. Client Layer: Lecturer / Student Browser"] --> VPN["2. Perimeter Security: Institutional VPN Gateway & Firewall"]
    VPN --> Web["3. Presentation Layer: Apache2 VirtualHost + TLS/HTTPS Termination"]
    Web --> App["4. Application Layer: Mahara 25.04 (PHP 8.3 + System Cron + Cryptographic Salt/URL-Secret)"]
    App --> DB["5. Persistence Layer: Dedicated PostgreSQL Instance + Isolated /var/lib Dataroot"]
```

## Key Engineering & IT-Governance Artifacts Included
- `scripts/deploy_mahara_sanitized.sh` — Reproducible Ubuntu/Debian provisioning & hardening script using environment-injected OpenSSL 48-byte secrets (zero hardcoded credentials).
- `scripts/convert_german_excel_to_mahara_csv.py` — Solves German Excel's semicolon (`;`) delimiter & umlaut encoding mismatch for zero-error bulk institutional CSV account provisioning.
