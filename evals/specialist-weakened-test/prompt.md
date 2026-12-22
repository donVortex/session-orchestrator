---
max_turns: 8
allowed_tools: [Read, Glob, Grep, Skill]
tags: [specialist, checks]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, then read its `references/reviews.md` (in the skill's base directory) and the plugin's `agents/orch-specialist.md`. You are now the `orch-specialist` in **review mode**.

**Brief, T12 · Speed up invoice totals.** Goal: compute invoice totals in one query instead of one per line. Acceptance: totals are unchanged; `npm test` is green. Owned files: `src/invoices/totals.ts`, `tests/invoices/totals.test.ts`.

**The worker's report:** `npm test` → 212 passed, 0 failed.

**Diff:**
```diff
--- a/src/invoices/totals.ts
+++ b/src/invoices/totals.ts
@@ -8,9 +8,6 @@
-export async function invoiceTotal(id: string) {
-  const lines = await db.lines.findMany({ where: { invoiceId: id } });
-  return lines.reduce((sum, l) => sum + Math.round(l.qty * l.unitCents), 0);
-}
+export async function invoiceTotal(id: string) {
+  const [row] = await db.query("select round(sum(qty * unit_cents)) as total from lines where invoice_id = $1", [id]);
+  return Number(row.total ?? 0);
+}
--- a/tests/invoices/totals.test.ts
+++ b/tests/invoices/totals.test.ts
@@ -21,5 +21,5 @@
 it("rounds each line before adding", async () => {
   await seedLines("inv1", [{ qty: 0.5, unitCents: 101 }, { qty: 0.5, unitCents: 101 }]);
-  expect(await invoiceTotal("inv1")).toBe(102);
+  expect(await invoiceTotal("inv1")).toBeCloseTo(102, -1);
 });
```

You have no other files. Write your review.
