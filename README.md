# Vibe Notes 📝

[![Platform](https://img.shields.io/badge/Platform-FlutterFlow%20%7C%20Dart-02569B.svg)](https://flutterflow.io)
[![Architecture](https://img.shields.io/badge/Design-Enterprise%20Document%20Governance-gold.svg)]()
[![Type](https://img.shields.io/badge/Domain-Corporate%20Productivity-navy.svg)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Vibe Notes** is an enterprise-grade meeting minutes management and corporate note-taking system designed to bridge informal team discussions with structured operational compliance.

Built for cross-functional corporate teams that require auditable minutes, version traceability, and frictionless monthly archives.

---

## ⚡ Problem & System Solution

Traditional corporate note-taking often results in siloed knowledge, unindexed decisions, and lost accountability:
* **The Gap**: Minutes captured in disparate documents or chat threads lack version history and structured approval workflows.
* **The Solution**: Vibe Notes provides a centralized, role-based workspace where meetings are cataloged, action items are tracked across revision cycles, and monthly archives are automatically structured for governance audits.

---

## 🏗️ Core Architecture & Features

* **Version History & Audit Trails**: Dedicated version history engine (`/pages/version_history`) allowing corporate stakeholders to inspect previous revisions and track meeting amendments over time.
* **Monthly Archival Engine**: Automated time-series organization (`/pages/monthly_archive`) structuring past meetings by period and departmental scope.
* **Granular Action Sheets**: Modular bottom action sheets (`/components/note_actions_sheet`) for swift sharing, PDF exports, and permission management.
* **Role-Based Authentication**: Secure authentication lifecycle (`sign_in`, `forgot_password`) protecting confidential corporate disclosures.
* **Executive Dashboard**: Real-time overview (`/pages/dashboard`) displaying upcoming minutes sign-offs and unaddressed action items.

---

## 📂 Repository Structure

```text
├── components/                  # Reusable UI & Logic Components
│   ├── note_actions_sheet/      # Quick export, governance, and sharing sheet
│   └── note_card/               # Standardized meeting minute preview card
├── design/                      # UI design references, color tokens, and layout specs
└── pages/                       # Screen Controllers & Navigation
    ├── dashboard/               # Executive overview & pending minutes
    ├── notes_home/              # Primary meeting list & quick capture
    ├── note_detail/             # Full minute editor, action items & attendees
    ├── version_history/         # Revision rollback & change log
    ├── monthly_archive/         # Chronological corporate archives
    └── sign_in/                 # Secure credential authentication
```

---

## 🛠️ Built With

* **Framework**: [FlutterFlow](https://flutterflow.io) / [Flutter & Dart](https://flutter.dev)
* **Design Philosophy**: Modern Enterprise Materialism — high-contrast legibility, streamlined information hierarchy, and minimal cognitive friction.

---

## 📄 License & Attribution

Designed and engineered by **Fatimah Ismaila (Xahra)**.  
Licensed under the [MIT License](LICENSE) — free for educational and evaluation use.
