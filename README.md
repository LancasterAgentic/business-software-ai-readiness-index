# 2026 Business Software AI & MCP Readiness Index

[![Connect with Universal MCP](https://universalmcp.app/badge/universal-mcp.svg)](https://universalmcp.app/connect/universal-mcp)
[![Release](https://img.shields.io/badge/release-v2026.12-302828?style=flat-square)](https://github.com/LancasterAgentic/business-software-ai-readiness-index/releases/tag/v2026.12)
[![License: MIT](https://img.shields.io/badge/license-MIT-F8A830?style=flat-square)](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/LICENSE)
[![Crawled Vendors](https://img.shields.io/badge/crawled_vendors-506%2C250-302828?style=flat-square)](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/census-2026-12.json)
[![Active Software Catalog](https://img.shields.io/badge/clean_B2B_catalog-167%2C204-1E6B45?style=flat-square)](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/vertical-scorecards.csv)
[![Universal MCP](https://img.shields.io/badge/Universal_MCP-100%25_Free_Gateway-F8A830?style=flat-square)](https://universalmcp.app)

> **The largest open empirical census of real-world business software AI & Model Context Protocol (MCP) readiness.**  
> **506,250** crawled B2B software vendors · **167,204** clean deduplicated active software programs · **20** industry vertical scorecards · **19** website languages · **MIT Licensed** open research data by **[Lancaster Agentic LLC](https://universalmcp.app)**.

---

- **MCP Documentation & Client Setup Guides:** [https://universalmcp.app/docs/mcp](https://universalmcp.app/docs/mcp)

## Executive Headlines (`v2026.12` — December 2026)

| Headline Metric | Audited Result | Scope |
|---|---:|---|
| **B2B Vendors With ZERO MCP Signal** | **`97.94%`** (`495,829 / 506,250`) | All crawled B2B software vendor domains |
| **Active Software With ZERO Native MCP** | **`92.84% – 98.32%`** | `167,204` clean catalog (`7.16%` broad · `3.63%` live probe · `1.68%` `/mcp` docs URL) |
| **Active Software With Public OpenAPI Spec** | **`1.69% – 3.03%`** | `2,830` auto-setup specs (`5,072` incl. crawler signals) |
| **Active Software Closed / No Public API** | **`62.93% – 65.57%`** | `105,224`–`109,637` programs (incl. `15,553` on-prem DB & `2,827` desktop signals) |
| **Production OAuth 2.0 vs. Static API Keys** | **`2.88%` vs. `27.69%`** | Static API keys outnumber native OAuth 2.0 by **`9.6×`** outside Silicon Valley flagships |
| **English vs. Non-English MCP Divide** | **`8.85%` vs. `1.17%–3.47%`** | English B2B apps are **~2× more API-ready** and **3×–7× more MCP-ready** than EU/LATAM software |

---

## Visual Summary Charts

### 1. The B2B Software Readiness Waterfall (`n = 167,204` Clean Active Programs)

```text
Native Official MCP (Broad)       7.16%  ██░░░░░░░░░░░░░░░░░░░░░░░░░░░░  ( 11,979 apps)
OpenAPI Spec (No Native MCP)      1.69%  █░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  (  2,823 apps)
Public REST API (No OpenAPI/MCP) 28.88%  █████████░░░░░░░░░░░░░░░░░░░░░  ( 48,291 apps)
Closed / On-Prem / Concierge     62.27%  ███████████████████░░░░░░░░░░░  (104,111 apps)
```

### 2. The Popularity Cliff (Top 1,000 Flagships vs. Real-World Long Tail)

```text
Public API Readiness by Demand Tier:
Top 1,000 Flagships              74.30%  ██████████████████████░░░░░░░░  (MCP: 14.80% | OAuth: 50.10%)
Ranks 1,001 – 10,000             53.92%  ████████████████░░░░░░░░░░░░░░  (MCP: 13.81% | OAuth: 18.63%)
Ranks 10,001 – 50,000            45.99%  ██████████████░░░░░░░░░░░░░░░░  (MCP: 10.96% | OAuth: 14.26%)
Ranks 50,001 – 167,204           32.41%  ██████████░░░░░░░░░░░░░░░░░░░░  (MCP:  5.30% | OAuth:  8.53%)
```

### 3. The Physical-Economy Blind Spot (Native MCP % — Top 5 vs. Bottom 5 Verticals)

```text
MOST MCP-READY VERTICALS
Marketing & Analytics            13.51%  ████████████████░░░░░░░░░░░░░░  (10,919 apps)
AI, Data & Automation            11.58%  ██████████████░░░░░░░░░░░░░░░░  (14,101 apps)
DevOps & IT/Security             11.18%  █████████████░░░░░░░░░░░░░░░░░  (10,970 apps)
Collaboration & Productivity      9.07%  ███████████░░░░░░░░░░░░░░░░░░░  ( 4,024 apps)
ERP & Accounting                  7.70%  █████████░░░░░░░░░░░░░░░░░░░░░  (32,374 apps)

LEAST MCP-READY VERTICALS (REAL-WORLD TRADES & REGULATED INDUSTRIES)
Field Service & Trades            2.15%  ███░░░░░░░░░░░░░░░░░░░░░░░░░░░  (   791 apps)
Automotive & Equipment            2.63%  ███░░░░░░░░░░░░░░░░░░░░░░░░░░░  (   456 apps)
Education & Nonprofit/Civic       3.08%  ████░░░░░░░░░░░░░░░░░░░░░░░░░░  ( 3,315 apps)
Hospitality & Food                3.46%  ████░░░░░░░░░░░░░░░░░░░░░░░░░░  ( 1,910 apps)
Logistics & Fleet                 3.83%  █████░░░░░░░░░░░░░░░░░░░░░░░░░  ( 1,174 apps)
*(Bar scale normalized to 25% max for vertical MCP comparison)*
```

### 4. Global Language Divide (Public API % & Native MCP %)

```text
English (en)      API 43.63%  ██████████░░░░░░░░░░░░░░  | MCP 8.85%  (127,826 apps)
Japanese (ja)     API 29.38%  ███████░░░░░░░░░░░░░░░░░  | MCP 5.38%  (    650 apps)
French (fr)       API 26.66%  ██████░░░░░░░░░░░░░░░░░░  | MCP 2.59%  (  2,817 apps)
Dutch (nl)        API 22.69%  █████░░░░░░░░░░░░░░░░░░░  | MCP 2.82%  (  1,027 apps)
Spanish (es)      API 22.58%  █████░░░░░░░░░░░░░░░░░░░  | MCP 2.76%  (  2,715 apps)
Portuguese (pt)   API 22.38%  █████░░░░░░░░░░░░░░░░░░░  | MCP 1.60%  (  6,519 apps)
German (de)       API 20.11%  █████░░░░░░░░░░░░░░░░░░░  | MCP 3.47%  (  4,700 apps)
Italian (it)      API 18.74%  ████░░░░░░░░░░░░░░░░░░░░  | MCP 1.17%  (    854 apps)
```

---

## Complete 20-Vertical Scorecard (`n = 167,204`)

| Rank | Software Vertical / Category | Apps | Broad MCP % | OpenAPI % | Public API % | OAuth Signal % | API Key (Catalog) | Closed / No-API % |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | **Customer Support & Success** | 1,297 | 7.56% | 4.55% | **52.97%** | 16.73% | 36.4% | 47.03% |
| 2 | **DevOps & IT/Security** | 10,970 | 11.18% | 4.48% | **50.47%** | 17.16% | 36.0% | 49.53% |
| 3 | **Marketing & Analytics** | 10,919 | 13.51% | 3.91% | **46.36%** | 13.46% | 33.8% | 53.64% |
| 4 | **Finance, FinTech & Insurance** | 1,886 | 5.30% | 3.98% | **43.96%** | 10.55% | 33.7% | 56.04% |
| 5 | **Collaboration & Productivity** | 4,024 | 9.07% | 3.73% | **39.94%** | 16.00% | 26.6% | 60.06% |
| 6 | **AI, Data & Automation** | 14,101 | 11.58% | 4.26% | **39.70%** | 14.22% | 29.4% | 60.30% |
| 7 | **ERP & Accounting** | 32,374 | 7.70% | 3.41% | **39.58%** | 12.29% | 30.1% | 60.42% |
| 8 | **E-Commerce & Retail** | 9,268 | 7.69% | 3.18% | **38.70%** | 8.87% | 30.4% | 61.30% |
| 9 | **CRM & Sales** | 6,331 | 6.82% | 2.53% | **38.11%** | 8.69% | 29.9% | 61.89% |
| 10 | **Legal & Compliance** | 6,644 | 7.04% | 3.09% | **37.54%** | 11.89% | 28.1% | 62.46% |
| 11 | **Logistics & Fleet** | 1,174 | 3.83% | 2.39% | **36.97%** | 7.92% | 26.8% | 63.03% |
| 12 | **HR & Payroll** | 4,778 | 5.06% | 2.70% | **36.61%** | 10.65% | 28.7% | 63.39% |
| 13 | **Field Service & Trades** | 791 | 2.15% | 1.90% | **35.65%** | 7.33% | 25.8% | 64.35% |
| 14 | **Healthcare & Clinical** | 11,064 | 4.37% | 2.03% | **34.57%** | 10.13% | 25.9% | 65.43% |
| 15 | **Manufacturing & Supply Chain** | 10,717 | 5.42% | 2.59% | **33.96%** | 8.30% | 26.8% | 66.04% |
| 16 | **Construction & Real Estate** | 5,329 | 5.20% | 2.61% | **32.71%** | 7.64% | 25.7% | 67.29% |
| 17 | **Hospitality & Food** | 1,910 | 3.46% | 1.57% | **29.79%** | 4.97% | 23.3% | 70.21% |
| 18 | **Education & Nonprofit/Civic** | 3,315 | 3.08% | 1.57% | **27.36%** | 8.27% | 19.6% | 72.64% |
| 19 | **Other B2B Software** | 29,856 | 3.85% | 2.02% | **27.09%** | 6.18% | 19.6% | 72.91% |
| 20 | **Automotive & Equipment** | 456 | 2.63% | 1.75% | **25.22%** | 4.82% | 16.4% | 74.78% |

---

## Repository Files & Open Dataset Index

Every file below is MIT-licensed and directly downloadable for journalists, analysts, VC researchers, and AI engineers:

| File | Description | Format |
|---|---|---|
| [`reports/state-of-ai-readiness-2026.md`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/reports/state-of-ai-readiness-2026.md) | Full publication-grade census report with waterfall, auth, popularity cliff, 20 verticals, language & country tables, and methodology | Markdown |
| [`data/census-2026-12.json`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/census-2026-12.json) | Complete machine-readable `v2026.12` census dataset (`universe_totals`, `headline_catalog_readiness`, `by_popularity_band`, `by_category_ranked`, `by_language`, `by_hq_country_top20`, `mcp_granularity_breakdown`) | JSON |
| [`data/vertical-scorecards.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/vertical-scorecards.csv) | All 20 canonical software vertical scorecards (counts + percentages for MCP, OpenAPI, Public API, OAuth, API Key, On-Prem, Desktop, Closed) | CSV |
| [`data/language-readiness.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/language-readiness.csv) | Website language AI & MCP readiness breakdown across 19 detected language cohorts | CSV |
| [`data/country-readiness-top20.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/country-readiness-top20.csv) | Top 20 HQ countries by B2B software catalog volume and API/MCP readiness | CSV |
| [`scripts/analyze.sql`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/scripts/analyze.sql) | Reproducible DuckDB SQL analysis reproducing every headline metric, integrity check, and vertical/language scorecard | DuckDB SQL |
| [`CITATION.cff`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/CITATION.cff) | Standard Citation File Format metadata for academic & press attribution | CFF |
| [`LICENSE`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/LICENSE) | MIT License (`Lancaster Agentic LLC`) | Text |

---

## Reproduce Locally in 1 Second (DuckDB)

```bash
git clone https://github.com/LancasterAgentic/business-software-ai-readiness-index.git
cd business-software-ai-readiness-index
duckdb < scripts/analyze.sql
```

---

## How to Cite This Dataset

### Markdown
```markdown
Lancaster Agentic LLC (2026). *2026 Business Software AI & MCP Readiness Index (v2026.12)*. GitHub. https://github.com/LancasterAgentic/business-software-ai-readiness-index
```

### APA (7th Edition)
```text
Lancaster Agentic LLC. (2026). 2026 Business Software AI & MCP Readiness Index (Version 2026.12) [Data set]. GitHub. https://github.com/LancasterAgentic/business-software-ai-readiness-index
```

### BibTeX
```bibtex
@dataset{lancaster_agentic_2026_ai_readiness_index,
  author       = {Lancaster Agentic LLC},
  title        = {2026 Business Software AI \& MCP Readiness Index},
  month        = dec,
  year         = 2026,
  publisher    = {GitHub},
  version      = {v2026.12},
  url          = {https://github.com/LancasterAgentic/business-software-ai-readiness-index}
}
```

---

## Related Open-Source Resources from Lancaster Agentic LLC

- **[Universal MCP (`universalmcp.app`)](https://universalmcp.app)** — 100% Free remote MCP gateway connecting Claude, ChatGPT, Cursor & AI agents to 100,000+ business software programs ([Security & Trust](https://universalmcp.app/security)) (Read-Only by default, per-person permissions, zero stored data).
- **[`LancasterAgentic/universalmcp`](https://github.com/LancasterAgentic/universalmcp)** — Flagship Universal MCP catalog, client configs, and community software requests.
- **[`LancasterAgentic/awesome-business-ai-prompts`](https://github.com/LancasterAgentic/awesome-business-ai-prompts)** — 144 copy-paste business prompts & 12 installable `SKILL.md` agent skill packs across 12 real-world business roles.
- **Release Archive:** [`v2026.12`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/releases/tag/v2026.12)
