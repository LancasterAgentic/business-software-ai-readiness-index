# 2026 State of Business Software AI & MCP Readiness — Full Census Report

**Release:** `v2026.12` (`2026-12-04`)  
**Published by:** **Lancaster Agentic LLC** ([universalmcp.app](https://universalmcp.app))  
**License:** MIT (Open Research Dataset — Free to cite, remix, and reproduce with attribution)  
**Machine-Readable Data:** [`data/census-2026-12.json`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/census-2026-12.json) · [`data/vertical-scorecards.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/vertical-scorecards.csv) · [`data/language-readiness.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/language-readiness.csv) · [`data/country-readiness-top20.csv`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/data/country-readiness-top20.csv)  
**Reproducible SQL:** [`scripts/analyze.sql`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/scripts/analyze.sql)

---

## Executive Summary

Despite rapid adoption of the **Model Context Protocol (MCP)** across developer tooling and AI coding assistants in 2025–2026, the overwhelming majority of software that real businesses run every day remains completely disconnected from AI agents.

To measure the real-world gap empirically — rather than extrapolating from the top 100 Silicon Valley SaaS tools — **Lancaster Agentic LLC** conducted a global census across **`506,250` discovered B2B software vendor domains**, extracting **`395,200` raw software product records** and normalizing **`167,204` clean, deduplicated active business software programs** (`167,145` unique domains) across **20 canonical industry verticals**.

### Five Headline Findings

1. **`97.94%` of All Crawled B2B Software Vendors Have Zero MCP Signal:** Across all **`506,250`** audited B2B software vendor domains, only **`10,421` (`2.06%`)** exhibit any Model Context Protocol signal, only **`3,446` (`0.68%`)** publish a discoverable OpenAPI/Swagger specification, and **`86.13%`** expose no public API signal at all.
2. **`92.84%–98.32%` of Active B2B Software Lacks Native MCP:** Even inside the clean, deduplicated **`167,204`** active business software catalog:
   - Only **`2,813` (`1.68%`)** expose a dedicated `/mcp` documentation URL (**`98.32%`** lack dedicated MCP docs).
   - Only **`6,073` (`3.63%`)** pass a live automated MCP endpoint/signal probe (**`96.37%`** lack a verified live MCP endpoint).
   - Under the broadest possible combined classification (automated crawling + LLM documentation extraction), **`11,979` apps (`7.16%`)** across `9,530` domains (`5.70%`) have any official MCP signal — leaving **`92.84%`** with zero native MCP support.
3. **The "API Cliff" — Nearly Two-Thirds Are Closed or Legacy (`62.93%–65.57%`):** Only **`2,830` (`1.69%`)** of catalog tools ship an auto-setup OpenAPI spec (`5,072` / `3.03%` including secondary crawler OpenAPI signals), and **`57,567` (`34.43%`)** expose a self-serve public API (`61,980` / `37.07%` including all crawler API signals). Roughly two-thirds (**`105,224`–`109,637`** programs) have no self-serve public API, including **`15,553` (`9.30%`)** on-premise database signals and **`2,827` (`1.69%`)** desktop software signals.
4. **Static API Keys Outnumber Native OAuth 2.0 Almost `10:1`:** In production catalog authentication, only **`4,819` (`2.88%`)** programs support native OAuth 2.0 (`17,872` / `10.69%` including website SSO/OAuth signals), compared to **`46,306` (`27.69%`)** relying on static API keys, **`8,140` (`4.87%`)** requiring direct database connectivity, and **`107,911` (`64.54%`)** closed/concierge systems.
5. **A Stark Global Language & Industry Divide:** English-language B2B software (`n = 127,826`) is **~2× more API-ready (`43.63%`)** and **3×–7× more MCP-ready (`8.85%`)** than Italian (`18.74%` API / `1.17%` MCP), German (`20.11%` API / `3.47%` MCP), Portuguese (`22.38%` API / `1.60%` MCP), and Spanish (`22.58%` API / `2.76%` MCP) regional software. Among major non-English European/APAC business markets, **Japan (`29.38%` API / `5.38%` MCP)** leads in native MCP adoption.

---

## 1. Audited Global Universe

| Universe Layer | Exact Audited Count (`2026-12-04`) |
|---|---:|
| **Total Audited B2B Software Vendors** | **506,250** |
| **Raw Extracted Software Products** | **395,200** |
| **Clean Deduplicated B2B Software Catalog** | **167,204** (`167,145` unique domains) |
| **Bespoke Grounded Technical Profiles Completed** | **155,896** |
| **Live API Specs Probed** | **157,713** |
| **Structured API Manifests Extracted** | **130,790** |
| **Verified B2B Customer Deployments Sampled** | **97,738** |
| **Canonical Industry Verticals** | **20** |

---

## 2. Readiness Waterfall & Authentication Breakdown (`n = 167,204`)

### 2.1 Connection Readiness Tiers

| Readiness Dimension | Exact Count | % of `167,204` Catalog | Notes |
|---|---:|---:|---|
| **Dedicated `/mcp` Docs URL** | 2,813 | 1.68% | Strictest official MCP documentation check |
| **Live Automated MCP Probe Signal** | 6,073 | 3.63% | Verified active MCP endpoint signal |
| **Broad Official MCP Signal (Combined)** | 11,979 | 7.16% | Includes announced & documented official MCPs |
| **Primary Mode: `openapi` (Auto-Setup OpenAPI Spec)** | 2,830 | 1.69% | `5,072` (`3.03%`) including secondary crawler OpenAPI signals |
| **Primary Mode: `rest` (Public REST / Live API Docs)** | 51,858 | 31.01% | `61,980` (`37.07%`) total with any public API |
| **Primary Mode: `byo` (Bring-Your-Own Endpoint/Spec)** | 2,879 | 1.72% | Self-hosted or custom-base-URL APIs |
| **Primary Mode: `concierge` (Closed / No Public API)** | 109,637 | 65.57% | `105,224` (`62.93%`) strict zero-API-signal |

### 2.2 Mutually Exclusive Readiness Waterfall

| Waterfall Tier | Apps | Share of Catalog |
|---|---:|---:|
| **1. Native Official MCP** | 11,979 | 7.16% |
| **2. Machine-Readable OpenAPI (No Native MCP)** | 2,823 | 1.69% |
| **3. Public REST API Docs (No OpenAPI, No MCP)** | 48,291 | 28.88% |
| **4. Closed / On-Prem / Concierge Only** | 104,111 | 62.27% |

### 2.3 Authentication Method Distribution

| Primary Catalog Auth | Apps | % of Catalog | Technical Observation |
|---|---:|---:|---|
| **`oauth2`** | 4,819 | 2.88% | `17,872` (`10.69%`) incl. website OAuth/SSO signals — heavily concentrated in Top-1,000 flagships (`50.10%`) |
| **`api_key`** | 46,306 | 27.69% | Dominant self-serve B2B auth (`~9.6×` more common than production OAuth 2.0) |
| **`db_direct`** | 8,140 | 4.87% | On-premise / direct SQL database (`15,553` on-prem signals; `2,827` desktop signals) |
| **`basic`** | 28 | 0.02% | Legacy HTTP Basic Auth |
| **`concierge` (No Self-Serve Auth)** | 107,911 | 64.54% | Requires assisted, partner, or custom connector onboarding |

---

## 3. The Popularity Cliff (Silicon Valley Flagships vs. Real-World Long Tail)

AI ecosystem benchmarks routinely over-index on the top 100–1,000 developer and horizontal SaaS tools. Segmenting the `167,204` catalog by real-world demand rank exposes a steep readiness cliff:

| Popularity Tier (Demand-Ranked) | Apps | Broad MCP % | OpenAPI % | Public API % | OAuth Signal % | Closed / No-API % |
|---|---:|---:|---:|---:|---:|---:|
| **Top 1,000 Flagship Software** | 1,000 | **14.80%** | **10.80%** | **74.30%** | **50.10%** | 25.70% |
| **Ranks 1,001 – 10,000 (Mid-Market)** | 9,000 | 13.81% | 5.49% | 53.92% | 18.63% | 46.08% |
| **Ranks 10,001 – 50,000 (Vertical SMB)** | 40,000 | 10.96% | 6.57% | 45.99% | 14.26% | 54.01% |
| **Ranks 50,001 – 167,204 (Long-Tail)** | 117,204 | **5.30%** | **1.57%** | **32.41%** | **8.53%** | **67.59%** |

Key takeaway: **Top-1,000 software is `6.9×` more likely to ship an OpenAPI spec, `5.9×` more likely to support OAuth 2.0, and `2.8×` more likely to have an official MCP signal than the `117,204` long-tail vertical tools that small and mid-market businesses actually run.**

---

## 4. Complete 20-Vertical AI & API Readiness Scorecard (Most → Least Ready)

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

### Vertical Highlights
- **Most API-Ready Verticals:** **Customer Support & Success (`52.97%`)**, **DevOps & IT/Security (`50.47%`)**, and **Marketing & Analytics (`46.36%`)** lead the market. Marketing & Analytics leads all categories in broad MCP adoption (**`13.51%`**), followed by AI, Data & Automation (**`11.58%`**) and DevOps & IT/Security (**`11.18%`**).
- **The Physical-Economy Blind Spot:** Real-world trades and regulated brick-and-mortar industries lag drastically in native MCP adoption: **Field Service & Trades (`2.15%` MCP / `64.35%` closed)**, **Automotive & Equipment (`2.63%` MCP / `74.78%` closed)**, **Education & Nonprofit/Civic (`3.08%` MCP / `72.64%` closed)**, **Hospitality & Food (`3.46%` MCP / `70.21%` closed)**, **Logistics & Fleet (`3.83%` MCP / `63.03%` closed)**, and **Healthcare & Clinical (`4.37%` MCP / `65.43%` closed)**.
- **ERP & Accounting Scale:** **ERP & Accounting** is the single largest vertical in global B2B software (**`32,374` programs** — `19.4%` of the entire catalog!), yet **`60.42%`** have no public REST API and **`92.30%`** have no native MCP server, alongside **`4,498` (`13.89%`)** on-premise database signals.

---

## 5. Geography & Website Language Readiness Divide

### 5.1 United States vs. International Software

| Cohort | Apps | Broad MCP % | OpenAPI % | Public API % | OAuth Signal % | Closed / No-API % |
|---|---:|---:|---:|---:|---:|---:|
| **United States (`hq_country = US`)** | 112,466 | **8.42%** | **3.58%** | **40.79%** | **12.43%** | 59.21% |
| **International & Global (Non-US)** | 54,738 | **4.59%** | **1.90%** | **29.42%** | **7.11%** | 70.58% |

### 5.2 Website Language Breakdown (`n >= 350` Identified Languages)

| Code | Website Language | Apps | Broad MCP % | OpenAPI % | Public API % | OAuth Signal % | Closed / No-API % |
|---|---|---:|---:|---:|---:|---:|---:|
| `en` | **English** | 127,826 | 8.85% | 3.60% | 43.63% | 12.96% | 56.37% |
| `unknown` | **Unknown (empty/short stub)** | 15,380 | 0.01% | 0.29% | 1.90% | 1.68% | 98.10% |
| `pt` | **Portuguese** | 6,519 | 1.60% | 1.15% | 22.38% | 2.24% | 77.62% |
| `de` | **German** | 4,700 | 3.47% | 1.28% | 20.11% | 4.83% | 79.89% |
| `fr` | **French** | 2,817 | 2.59% | 1.81% | 26.66% | 4.83% | 73.34% |
| `es` | **Spanish** | 2,715 | 2.76% | 2.17% | 22.58% | 4.09% | 77.42% |
| `nl` | **Dutch** | 1,027 | 2.82% | 1.27% | 22.69% | 4.67% | 77.31% |
| `it` | **Italian** | 854 | 1.17% | 0.59% | 18.74% | 1.64% | 81.26% |
| `ja` | **Japanese** | 650 | 5.38% | 0.77% | 29.38% | 6.92% | 70.62% |
| `ro` | **Romanian** | 511 | 0.78% | 1.37% | 19.96% | 3.72% | 80.04% |
| `pl` | **Polish** | 457 | 2.19% | 3.06% | 26.04% | 3.94% | 73.96% |
| `ru` | **Russian** | 389 | 4.37% | 5.66% | 46.79% | 8.74% | 53.21% |
| `zh` | **Chinese** | 389 | 6.17% | 4.37% | 56.30% | 12.85% | 43.70% |
| `tr` | **Turkish** | 359 | 4.18% | 4.18% | 28.97% | 6.41% | 71.03% |

### 5.3 Top 15 HQ Countries by Software Catalog Volume

| HQ Country | Apps | Broad MCP % | OpenAPI % | Public API % | Closed / No-API % |
|---|---:|---:|---:|---:|---:|
| `US` | 112,466 | 8.42% | 3.58% | 40.79% | 59.21% |
| `GLOBAL` | 9,696 | 10.57% | 3.77% | 43.15% | 56.85% |
| `BR` | 7,486 | 1.59% | 1.06% | 22.91% | 77.09% |
| `GB` | 6,668 | 4.09% | 1.75% | 30.37% | 69.63% |
| `DE` | 4,479 | 4.24% | 1.96% | 25.30% | 74.70% |
| `FR` | 3,049 | 3.74% | 1.34% | 25.58% | 74.42% |
| `IN` | 2,630 | 2.40% | 0.80% | 28.48% | 71.52% |
| `AU` | 1,999 | 3.30% | 1.35% | 28.01% | 71.99% |
| `RO` | 1,992 | 2.81% | 1.96% | 29.77% | 70.23% |
| `CA` | 1,529 | 2.88% | 1.77% | 25.05% | 74.95% |
| `SG` | 1,125 | 3.82% | 0.80% | 24.98% | 75.02% |
| `NO` | 1,065 | 4.41% | 1.50% | 25.35% | 74.65% |
| `CH` | 1,050 | 3.14% | 1.71% | 23.33% | 76.67% |
| `IT` | 964 | 2.49% | 1.45% | 21.58% | 78.42% |
| `EE` | 887 | 3.16% | 1.01% | 25.14% | 74.86% |

---

## 6. Methodology & Data Provenance

1. **Discovery & Crawl Corpus (`n = 506,250`):** Automated discovery of global B2B software vendor domains across public registries, category directories, developer portals, and vendor documentation crawls.
2. **Entity Resolution & Deduplication (`395,200` → `167,204`):** Normalization of root domains, removal of parked/dead domains, agencies, non-software directories, and duplicate listings, yielding **`167,204` active B2B software programs** across **`167,145` unique domains** mapped into **20 canonical verticals**.
3. **Multi-Stage API & MCP Signal Probing:**
   - **Strict Docs URL Check:** Direct presence of official `/mcp` documentation routes (`1.68%`).
   - **Live Automated Endpoint Probe:** Probing `/.well-known/mcp*`, OpenAPI/Swagger paths (`/openapi.json`, `/swagger.json`, `/api-docs`), developer subdomains (`docs.*`, `developer.*`, `api.*`), and OAuth/auth metadata (`3.63%` live MCP signal; `157,713` API specs probed; `130,790` structured manifests extracted).
   - **Broad Combined Classification:** Combining live crawler probes with structured extraction from vendor documentation (`7.16%` broad official MCP signal).
4. **Language Detection:** Automated primary-language detection (`lingua-py`) on fetched vendor homepage & documentation text.
5. **Reproducibility:** Every headline percentage and table in this report can be reproduced locally in under one second with DuckDB via [`scripts/analyze.sql`](https://github.com/LancasterAgentic/business-software-ai-readiness-index/blob/main/scripts/analyze.sql).

---

## 7. Bridging the 92.84%–98.32% MCP Gap

Because over 92% of active business software still lacks a native MCP server — and 62%+ lacks a modern OAuth 2.0 or OpenAPI interface — waiting for every vertical software vendor to ship an official MCP server would leave most businesses unable to use AI safely for years.

**Universal MCP** ([universalmcp.app](https://universalmcp.app)) is a **100% free remote MCP gateway** built by **Lancaster Agentic LLC** that connects **Claude, ChatGPT, Cursor, Gemini, and AI agents** to **100,000+ business software programs** with **read-only by default** safety, **per-person permissions**, and **zero stored business records**.

- Browse all live integrations: [https://universalmcp.app](https://universalmcp.app)
- Business-role AI prompts & skills: [LancasterAgentic/awesome-business-ai-prompts](https://github.com/LancasterAgentic/awesome-business-ai-prompts)
- Request a missing software connector: [LancasterAgentic/universalmcp Issues](https://github.com/LancasterAgentic/universalmcp/issues)
