-- ============================================================================
-- 2026 Business Software AI & MCP Readiness Index — Reproducible DuckDB Analysis
-- Publisher: Lancaster Agentic LLC (https://universalmcp.app)
-- Dataset:   v2026.12 (506,250 crawled B2B vendors / 167,204 clean catalog apps)
-- Usage:     duckdb < scripts/analyze.sql
-- ============================================================================

.mode markdown

-- 1. Global Universe & Headline MCP/API Totals (from JSON)
SELECT '=== 1. GLOBAL UNIVERSE TOTALS ===' AS section;
SELECT
    universe_totals.verified_discovered_vendors_sqlite AS crawled_vendors,
    universe_totals.raw_stage6_master_products         AS raw_extracted_products,
    universe_totals.clean_deduped_software_catalog     AS clean_deduped_apps,
    universe_totals.unique_catalog_domains             AS unique_domains,
    universe_totals.stage3_api_specs_probed            AS api_specs_probed,
    universe_totals.stage3b_api_manifests_extracted    AS api_manifests_extracted,
    universe_totals.canonical_categories               AS canonical_verticals
FROM read_json_auto('data/census-2026-12.json');

-- 2. Strict vs. Broad Zero-MCP Gap Across 506,250 Vendors & 167,204 Clean Apps
SELECT '=== 2. MCP ADOPTION GRANULARITY ===' AS section;
SELECT
    mcp_granularity_breakdown.all_506250_discovered_vendors.crawl_has_mcp_signal_pct AS all_vendors_mcp_pct,
    ROUND(100.0 - mcp_granularity_breakdown.all_506250_discovered_vendors.crawl_has_mcp_signal_pct, 2) AS all_vendors_zero_mcp_pct,
    mcp_granularity_breakdown.catalog_167204.explicit_mcp_docs_url_pct AS catalog_explicit_mcp_docs_pct,
    mcp_granularity_breakdown.catalog_167204.stage3_live_mcp_probe_pct AS catalog_live_probe_mcp_pct,
    headline_catalog_readiness.native_official_mcp_pct                 AS catalog_broad_official_mcp_pct,
    ROUND(100.0 - headline_catalog_readiness.native_official_mcp_pct, 2) AS catalog_zero_native_mcp_pct
FROM read_json_auto('data/census-2026-12.json');

-- 3. Complete 20-Vertical AI & API Readiness Scorecard (Ranked by Public API %)
SELECT '=== 3. ALL 20 VERTICAL SCORECARDS ===' AS section;
SELECT
    rank,
    category,
    total_apps,
    native_official_mcp_pct AS mcp_pct,
    openapi_spec_pct        AS openapi_pct,
    public_rest_api_pct     AS public_api_pct,
    oauth2_signal_pct       AS oauth_signal_pct,
    catalog_api_key_pct     AS catalog_api_key_pct,
    closed_or_concierge_pct AS closed_no_api_pct
FROM read_csv_auto('data/vertical-scorecards.csv')
ORDER BY rank ASC;

-- 4. Weighted Totals Verification Check (Must Sum to 167,204 Clean Apps)
SELECT '=== 4. INTEGRITY CHECK (SUM OF 20 VERTICALS) ===' AS section;
SELECT
    SUM(total_apps) AS sum_apps,
    SUM(native_official_mcp) AS sum_native_mcp,
    ROUND(100.0 * SUM(native_official_mcp) / SUM(total_apps), 2) AS weighted_mcp_pct,
    SUM(public_rest_api) AS sum_public_api,
    ROUND(100.0 * SUM(public_rest_api) / SUM(total_apps), 2) AS weighted_public_api_pct,
    SUM(closed_or_concierge) AS sum_closed,
    ROUND(100.0 * SUM(closed_or_concierge) / SUM(total_apps), 2) AS weighted_closed_pct
FROM read_csv_auto('data/vertical-scorecards.csv');

-- 5. Top 5 Most vs. Bottom 5 Least AI-Ready Industries
SELECT '=== 5. MOST VS. LEAST READY VERTICALS (API + MCP COMPOSITE) ===' AS section;
WITH scored AS (
    SELECT
        category,
        total_apps,
        native_official_mcp_pct AS mcp_pct,
        public_rest_api_pct     AS api_pct,
        closed_or_concierge_pct AS closed_pct,
        ROUND((public_rest_api_pct + native_official_mcp_pct * 2.0), 2) AS composite_score
    FROM read_csv_auto('data/vertical-scorecards.csv')
)
SELECT * FROM scored ORDER BY composite_score DESC;

-- 6. Global Website Language Readiness Divide (English vs. Non-English Markets)
SELECT '=== 6. ENGLISH VS. MAJOR NON-ENGLISH MARKETS ===' AS section;
SELECT
    lang_code,
    language_name,
    total_apps,
    native_official_mcp_pct AS mcp_pct,
    openapi_spec_pct        AS openapi_pct,
    public_rest_api_pct     AS public_api_pct,
    closed_or_concierge_pct AS closed_pct
FROM read_csv_auto('data/language-readiness.csv')
WHERE total_apps >= 350 AND lang_code != 'unknown'
ORDER BY total_apps DESC;

-- 7. English vs. Aggregate Non-English Gap Multiplier
SELECT '=== 7. ENGLISH VS. NON-ENGLISH MULTIPLIER ===' AS section;
SELECT
    CASE WHEN lang_code = 'en' THEN 'English (en)' ELSE 'Non-English Identified' END AS cohort,
    SUM(total_apps) AS apps,
    ROUND(100.0 * SUM(native_official_mcp) / SUM(total_apps), 2) AS mcp_pct,
    ROUND(100.0 * SUM(openapi_spec) / SUM(total_apps), 2)        AS openapi_pct,
    ROUND(100.0 * SUM(public_rest_api) / SUM(total_apps), 2)     AS public_api_pct,
    ROUND(100.0 * SUM(closed_or_concierge) / SUM(total_apps), 2) AS closed_pct
FROM read_csv_auto('data/language-readiness.csv')
WHERE lang_code != 'unknown'
GROUP BY 1
ORDER BY 1;

-- 8. Top 15 HQ Countries by Software Catalog Volume
SELECT '=== 8. TOP 15 HQ COUNTRIES ===' AS section;
SELECT
    rank,
    hq_country,
    total_apps,
    native_official_mcp_pct AS mcp_pct,
    openapi_spec_pct        AS openapi_pct,
    public_rest_api_pct     AS public_api_pct,
    closed_or_concierge_pct AS closed_pct
FROM read_csv_auto('data/country-readiness-top20.csv')
WHERE rank <= 15
ORDER BY rank ASC;
