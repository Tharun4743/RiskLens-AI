# 🔍 RiskLens AI

**Evidence-first banking transaction risk investigation assistant and AI-powered anomaly scoring dossier generator for analysts.**

[![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/Backend-FastAPI_%2B_SQLAlchemy-009688?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![React](https://img.shields.io/badge/Frontend-React_18_%2B_TypeScript-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![Google GenAI](https://img.shields.io/badge/AI-Google_GenAI_(Gemini)-4285F4?style=flat-square&logo=google&logoColor=white)](https://ai.google.dev/)
[![Supabase](https://img.shields.io/badge/Database-Supabase_PostgreSQL-3ECF8E?style=flat-square&logo=supabase&logoColor=white)](https://supabase.com/)
[![License](https://img.shields.io/badge/License-Proprietary-DC2626?style=flat-square)](LICENSE.md)

---

## 🖼️ Visual Preview & System Architecture

RiskLens AI enforces a strict separation between **deterministic Python risk evaluation** and **evidence-grounded generative AI narration**. Rules and priority scores are computed deterministically from customer transaction ledgers, while Gemini synthesizes structured analyst explanations validated against source transaction IDs.

```mermaid
flowchart LR
    FE["React 18 + TypeScript UI<br/>(Recharts, Evidence & Chat Drawers)"] --> API["FastAPI REST API<br/>(Customers, Transactions, Investigations, Reports)"]
    API --> Engine["Deterministic Risk Engine<br/>(Baseline, Rules R001–R004, Correlation, Scoring)"]
    Engine --> Evidence["Evidence Packet Builder<br/>(Source-Traceable Citations)"]
    Evidence --> AI["Google GenAI (Gemini 2.5 Flash)<br/>+ Hallucination Validator & Fallback"]
    API --> PDF["ReportLab PDF Dossier Exporter"]
    API --> DB[("SQLAlchemy 2.0 ORM<br/>Supabase PostgreSQL / SQLite")]
```

> **Technical Documentation:** Full architecture details and formal reporting are available in [Technical Report (REPORT.pdf)](REPORT.pdf) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

---

## Existing Solutions & Critical Gaps

- **Opaque Black-Box Scoring:** Traditional ML-based fraud/AML tools output risk scores without traceable transaction-level justification, making analyst triage and regulatory audits difficult.
- **Unverified LLM Narratives:** Naive generative AI wrappers can hallucinate transaction IDs, amounts, or findings when summarizing financial ledgers without strict schema and citation validation.
- **Siloed Rule Alerts:** Legacy rule engines trigger isolated alerts without correlating multi-rule behavioral shifts (e.g., new payee bursts combined with odd-hours transfers) into a single incident dossier.

## Proposed Solution

RiskLens AI separates **deterministic Python risk evaluation** from **evidence-grounded generative AI narration**:
1. **Deterministic Evaluation (`src/engine/`):** Computes per-customer statistical baselines (`baseline.py`), evaluates rules `R001`–`R004` (`rules.py`), clusters correlated events (`correlation.py`), and calculates an interpretable `0–100` priority score (`scoring.py`).
2. **Evidence-First Grounding (`src/evidence/` & `src/ai/`):** Packages verified transaction and finding IDs into an evidence packet, then uses `google-genai` (`gemini-2.5-flash`) with Pydantic structured schemas, citation validation, and automatic deterministic fallback.
3. **Analyst Workbench & Dossier Export (`frontend/` & `src/utils/pdf_generator.py`):** Provides a React 18 + TypeScript dashboard with Recharts analytics, Evidence and Analyst Chat drawers, and ReportLab PDF dossier export.

## Technical Approach & System Architecture

```mermaid
flowchart TD
    UI["React 18 + TypeScript Workbench (Recharts, Evidence & Chat Drawers)"] --> API["FastAPI REST API (Customers, Transactions, Investigations, Reports)"]
    API --> Baseline["Behavioral Baseline Profiler (Pandas & NumPy)"]
    Baseline --> Rules["Deterministic Rule Engine (R001-R004)"]
    Rules --> Corr["Correlated Incident Clustering & Priority Scoring (0-100)"]
    Corr --> Evidence["Evidence Packet Builder (Source-Traceable Citations)"]
    Evidence --> AI["Google GenAI (Gemini 2.5 Flash) + Citation Validator & Fallback"]
    API --> PDF["ReportLab PDF Dossier Exporter"]
    API --> DB["SQLAlchemy 2.0 ORM (Supabase PostgreSQL / SQLite)"]
```

## Impact

- **Audit-Ready Transparency:** Every AI-generated summary and analyst chat response is validated against source transaction and finding IDs, with deterministic fallback ensuring zero ungrounded claims.
- **Faster Analyst Triage:** Correlated incident clustering and `0–100` priority scoring (`NORMAL`, `LOW`, `MODERATE`, `HIGH`) consolidate multi-rule anomalies into actionable dossiers (`REP-INV-XXXX`) ready for SAR/compliance review.

---

## ✨ Key Features

- **Deterministic Behavioral Baseline & Rule Engine (`R001`–`R004`)**: Computes per-customer statistical profiles (median, 95th percentile, typical active hours, and channel mix) via Pandas/NumPy and evaluates four deterministic rules—Unusually Large Transfer (`R001`), New Payee Burst (`R002`), Odd-Hours Activity (`R003`), and Behavioural Pattern Break (`R004`)—while filtering recurring regular payments.
- **Correlated Incident Clustering & Priority Scoring**: Groups related findings into correlated event clusters and computes an interpretable `0–100` Investigation Priority Score (`NORMAL`, `LOW`, `MODERATE`, `HIGH`) with multi-rule compounding synergy, explicitly framed for analyst triaging rather than automated fraud determination.
- **Hallucination-Guarded AI Explanations & Analyst Q&A**: Integrates `google-genai` (`gemini-2.5-flash`) with Pydantic structured schemas to generate summaries and interactive chat responses grounded strictly in verified evidence packets, protected by transaction/finding ID validation and automatic deterministic fallback.
- **Interactive Analyst Workbench**: React + TypeScript + Tailwind CSS dashboard featuring customer profile management, CSV transaction upload, searchable/sortable ledger views, Recharts analytics, a slide-over Evidence Drawer, and an Analyst Chat Drawer with light/dark mode support.
- **Audit-Ready Dossier & PDF Generation**: Produces structured investigation reports (`REP-INV-XXXX`) complete with traceable transaction evidence, investigator action checklists, documented unknowns, and downloadable banking-grade PDF dossiers via ReportLab.
- **Dual-Dialect Persistence**: Built on SQLAlchemy 2.0 and Alembic with connection-pooled Supabase PostgreSQL support (`psycopg`) alongside seamless SQLite fallback and pre-seeded synthetic banking cases.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend Client** | React 18, TypeScript, Vite, Tailwind CSS, Recharts, Lucide React |
| **Backend & API** | FastAPI, Uvicorn, Pydantic v2, Python-Multipart |
| **Risk & Analytics Engine** | Python 3.11+, Pandas, NumPy, Deterministic Rules (`R001`–`R004`) |
| **AI & Grounding Layer** | Google GenAI SDK (`google-genai`, Gemini 2.5 Flash), Citation Validator, Deterministic Fallback |
| **Database & Persistence** | SQLAlchemy 2.0, Alembic, PostgreSQL (`psycopg`), Supabase, SQLite |
| **Reporting & Verification** | ReportLab (PDF Dossiers), Pytest, Pytest-AsyncIO, HTTPX |
| **Deployment** | Vercel (`@vercel/python` + `@vercel/static-build`) |

---

## 👤 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 📄 License

This project is governed by [LICENSE.md](LICENSE.md).

<!--
SEO & Recruiter Metadata:
Project: RiskLens AI (RiskLens-AI)
Author: Tharunkumar K (Tharun4743) — B.Tech IT, V.S.B. Engineering College (VSBEC), Karur
Domain: FinTech, AML Compliance, Banking Transaction Risk Investigation, Evidence-First AI, Anomaly Scoring Dossier
Core Stack: FastAPI, Python, React 18, TypeScript, Tailwind CSS, Recharts, Pandas, NumPy, Google GenAI (Gemini), SQLAlchemy, Supabase PostgreSQL, ReportLab
Key Capabilities: Deterministic Rule Engine (R001-R004), Behavioral Baseline Profiling, Correlated Incident Clustering, Priority Scoring (0-100), Hallucination Validation, PDF Report Generation
-->
