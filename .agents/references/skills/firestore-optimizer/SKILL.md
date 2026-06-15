---
name: firestore-optimizer
description: Optimize Firestore usage in Cloud Functions and client code. Use when reviewing or writing Firestore reads/writes, reducing latency, cutting read costs, or when the user mentions slow Firestore, N+1 queries, batch reads, or Firestore performance.
---

# Firestore Optimizer

Apply when working with Firestore in Firebase Cloud Functions or client code to reduce latency and read costs.

## 1. Avoid N+1 and sequential reads

**Bad:** Loop with `await` inside — each iteration is a round-trip.

```ts
for (const doc of snap.docs) {
  const ok = await hasAccess(uid, doc.id);  // N round-trips
  if (ok) list.push(toItem(doc));
}
```

**Good:** One batch or parallel reads.

```ts
// Option A: Batch get (Admin SDK) — single round-trip per chunk (max 100 refs per getAll)
const refs = snap.docs.map((d) => db.doc(`projects/${d.id}/access/${uid}`));
const BATCH = 100;
const allSnaps: FirebaseFirestore.DocumentSnapshot[] = [];
for (let i = 0; i < refs.length; i += BATCH) {
  const chunk = await db.getAll(...refs.slice(i, i + BATCH));
  allSnaps.push(...chunk);
}
const list = snap.docs.filter((_, i) => allSnaps[i]?.exists).map(toItem);

// Option B: Parallel reads when batch get not possible
const results = await Promise.all(refs.map((ref) => ref.get()));
const list = snap.docs.filter((_, i) => results[i].exists).map(toItem);
```

Prefer **getAll** when reading many docs by known refs (fewer round-trips than Promise.all of `get()`).

## 2. Parallelize independent reads

If you need several documents and they don’t depend on each other, fetch in parallel:

```ts
const [userSnap, tenantSnap, settingsSnap] = await Promise.all([
  db.collection("users").doc(uid).get(),
  db.collection("tenants").doc(tenantId).get(),
  db.collection("settings").doc("app").get(),
]);
```

Do the same for multiple user/member docs (e.g. in member list): collect IDs, then `Promise.all(ids.map(id => db.collection("users").doc(id).get()))`.

## 3. Reduce read volume

- **Counts:** Use `getCountFromServer()` (or equivalent) instead of fetching full documents when you only need a count (charges per 1000 index entries, not per doc).
- **Pagination:** Use `limit(n)` and `startAfter(lastDoc)` (cursor). Avoid `offset()` — skipped docs are still read and billed.
- **Listeners:** Initial snapshot is one read per doc; each change is one read per changed doc. Prefer one-time `get()` when you don’t need real-time updates.
- **Fields:** `select()` reduces bandwidth only; you are still charged per document read.

## 4. Query and index usage

- Add **composite indexes** for queries that filter on multiple fields or use `orderBy` on a different field (follow Firestore console error links).
- **Do not add single-field indexes to firestore.indexes.json.** Queries that use only one `where("field", "==", value)` (or a single `orderBy`) are covered by Firestore's automatic single-field indexes. If you add such an index to `firestore.indexes.json`, deploy will fail with: *"this index is not necessary, configure using single field index controls"*. Only put **composite** indexes (two or more fields, or where + orderBy on different fields) in `firestore.indexes.json`.
- Prefer **equality filters** that match a composite index; avoid merge-joins that scan large sets.
- **Collection group** queries scan all collections with that ID across parents; filter in memory only when necessary. Prefer a top-level collection with a `tenantId` (or similar) field when you need “all members of this tenant” so you can query `where("tenantId", "==", tenantId)`.

## 5. Writes and structure

- **Batch writes:** Keep batches modest (e.g. tens of writes per batch) for lower latency; for bulk non-atomic writes, parallel single writes can outperform one huge batch.
- **Document IDs:** Avoid monotonically increasing IDs (e.g. 1, 2, 3 or timestamps) to prevent hotspots; use auto IDs or random/hash-based IDs.
- **Index exemptions:** For fields that are never queried (e.g. long text, TTL-only), add collection-level exemptions to reduce write cost and latency.

## 6. Cloud Functions checklist

When reviewing a callable or trigger:

- [ ] No `for`/`forEach` with `await` inside that does a Firestore read per iteration; use batch get or Promise.all.
- [ ] Independent reads (e.g. membership + projects + user) run in parallel with Promise.all.
- [ ] List/count operations use limit + cursor pagination where appropriate.
- [ ] Collection group queries are not used when a single collection + `where("tenantId", "==", id)` would suffice.

## Reference

- [Firestore best practices](https://cloud.google.com/firestore/docs/best-practices) — location, indexes, scaling, cursors.
- [Resolve latency](https://cloud.google.com/firestore/docs/resolve-latency) — batch size, parallel writes.
