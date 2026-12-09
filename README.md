# RiskLens-AI — FastAPI + Gemini AML & Risk Assessment Platform

[![FastAPI](https://img.shields.io/badge/Backend-FastAPI_%2B_SQLAlchemy-009688?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Gemini](https://img.shields.io/badge/AI-Google_GenAI-4285F4?style=flat-square&logo=google&logoColor=white)](#)
[![Supabase](https://img.shields.io/badge/Database-Supabase_PostgreSQL-3ECF8E?style=flat-square&logo=supabase&logoColor=white)](https://supabase.com/)

A risk and financial analysis platform built with **FastAPI, Uvicorn, SQLAlchemy/Alembic/psycopg, Pandas/NumPy, `google-genai`, ReportLab, and Supabase** (`src/{ai,api,database,engine,evidence,utils}`), paired with a `frontend/` web client.

---

## ⚙️ Technical Approach & System Architecture

```mermaid
graph TD
    FE["Frontend Client (frontend/)"] --> API["FastAPI + Uvicorn (src/api/)"]
    API --> Engine["Risk Engine + Pandas/NumPy (src/engine/)"]
    API --> AI["Google GenAI (src/ai/)"]
    API --> DB[("Supabase PostgreSQL + SQLAlchemy")]
```

---

## 🔒 License

Governed by [LICENSE.md](LICENSE.md). • [Technical Report](REPORT.pdf)
