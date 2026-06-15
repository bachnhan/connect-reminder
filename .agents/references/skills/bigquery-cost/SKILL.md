---
name: bigquery-cost
description: Cost-effective BigQuery and Firestore usage. Use when reviewing or writing BigQuery queries, event/analytics tables, streaming inserts, or when the user mentions BigQuery cost, Firestore cost, or splitting OLTP vs OLAP.
---

# BigQuery + Firestore Cost Effectiveness

Apply when working with BigQuery (event analytics, heatmap, dashboard) and Firestore (app state) to control cost and keep the split efficient.

## 1. BigQuery: you pay for bytes scanned, not returned

- **On-demand:** ~$6.25/TiB scanned; first 1 TiB/month free. Adding `LIMIT` does **not** reduce cost — BigQuery still scans up to that limit. Cost is driven by **how much data is read** (partitions + columns).
- **Always restrict by partition:** Analytics tables are partitioned by **`event_date`**. Every query must include `event_date` (or `event_date BETWEEN ...`) in the WHERE clause so only relevant partitions are scanned. Queries without a date filter can scan the whole table and are expensive.
- **Select only needed columns:** `SELECT *` scans every column. Prefer `SELECT logger_key, event_type, url, event_timestamp, ...` so large columns (e.g. `payload`) are not scanned when not needed.
- **Two tables instead of `stream`:** The codebase uses **`statistical_hits`** (page views, conversions, A/B exposures) and **`behavioral_events`** (click / wait / hidden + payload for heatmap detail). There is **no** `stream` column — table choice + **`event_type`** replace the old single-table `stream = 'logger' | 'ab'` model. Filter by **`logger_key`** (and **`event_type`** as needed) so clustering can prune reads.

## 2. Partition and cluster every analytics table

- **Partition by date:** Use `event_date` (or similar) as partition field so queries by date range only touch those partitions.
- **Cluster by high-cardinality filters:** Match deployed DDL (see `docs/features/heatmap-data.md`). Typical clustering includes **`logger_key`**, **`event_type`**, and URL/experiment fields depending on the table — not `stream`.
- **Partition/table expiration:** For event data you only need for a fixed period, set partition expiration or table expiration (e.g. 90 days) in the table definition to avoid unbounded storage cost.

## 3. Streaming insert cost

- **Streaming inserts** are billed per row (separate from query/storage). For very high throughput, consider batch load jobs (e.g. from Pub/Sub to BigQuery via Dataflow or scheduled load) instead of row-by-row streaming from Cloud Functions. For moderate event volume (thousands per day), streaming is acceptable and keeps data queryable within seconds.
- **Avoid duplicate inserts:** Ensure the ingest path (e.g. `loggerCollect` + `loggerCollectSubscriber`) does not double-write the same event to BigQuery (Pub/Sub OR direct insert per message, not both).

## 4. Firestore for app state, BigQuery for analytics

- **Firestore:** Use for transactional, low-volume, document-shaped data: projects, experiments, patterns, memberships, heatmap summary cache. Firestore is charged per read/write; keep list/count operations bounded (limit + cursor, batch get). See the **Firestore Optimizer** skill.
- **BigQuery:** Use for high-volume, append-only, analytical workloads: event streams (page_view, click, exposure, conversion). No per-doc read limit; use date-bounded queries and aggregate in SQL.
- **Do not** store event streams in Firestore for analytics (unbounded reads, 50k limit, high cost). Do not run complex aggregations or full-table scans in Firestore.

## 5. Query patterns in this project

- **Heatmap / dashboard:** Queries in `functions/src/helpers/bigquery-queries.ts` use **`event_date`** bounds and filter by **`logger_key`** and **`event_type`** (and URL/device/experiment when applicable). Keep these filters; avoid queries that scan all partitions or all columns on wide rows.
- **Logger HTTP:** **`loggerCollect`** is **ingest-only** (`POST` JSON events to BigQuery via Pub/Sub or direct insert). There is **no** BigQuery-backed GET meta/list on collect — do not reintroduce unbounded list endpoints without auth, tight date windows, and product need.
- **New queries:** Add a `WHERE event_date >= ... AND event_date <= ...` (or equivalent) and only `SELECT` columns you need. Prefer aggregation in SQL (COUNT, COUNT DISTINCT) over fetching many rows and aggregating in Node when possible.

## 6. Checklist when adding or reviewing BigQuery usage

- [ ] Every query includes a partition filter (`event_date` range or single date).
- [ ] SELECT lists only required columns (avoid `SELECT *` on wide tables).
- [ ] Filters align with table semantics (`statistical_hits` vs `behavioral_events`) and clustering-friendly predicates (`logger_key`, `event_type`, etc.).
- [ ] No duplicate ingest path writing the same event to BigQuery twice.
- [ ] Firestore is used only for app/config data; event/analytics data lives in BigQuery.

## Reference

- [BigQuery: Estimate and control costs](https://cloud.google.com/bigquery/docs/best-practices-costs)
- [BigQuery: Optimize storage and performance](https://cloud.google.com/bigquery/docs/best-practices-storage)
- **Dataset:** `navinome_analytics` (or `BIGQUERY_DATASET`). **Tables:** **`statistical_hits`** and **`behavioral_events`**, partitioned by **`event_date`**. Clustering: see **`docs/features/heatmap-data.md`** (per-table fields).
