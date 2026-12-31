---
name: product-discovery
description: Identify and frame actionable product problems from user experiences, interviews, feedback, workarounds and observed behavior. Use when exploring app ideas, choosing a target audience, investigating unmet needs, or deciding which problem to research before planning a product.
---

# Product Discovery

Turn a vague idea or a request for features into a problem brief that can be investigated. Make it useful for a solo developer with limited time.

## Inputs and scope

Accept an idea, observed friction, a domain, or existing feedback. Establish the intended user, situation and developer constraints from available context. Ask a short clarifying question if a missing detail would materially change the audience or problem; otherwise label provisional assumptions and continue. If the user has only a solution idea, treat its problem as a hypothesis.

## Procedure

1. Identify who experiences the problem and when. Distinguish user, buyer and affected people where relevant.
2. Describe the desired outcome in the user's terms. Trace the current workflow, alternatives (including doing nothing), friction, frequency, consequence and switching costs. Avoid assuming that a feature request identifies the root cause.
3. Gather or organize evidence. Prefer actual examples of recent behavior, authorized user notes and relevant firsthand reports. Assign evidence IDs (E1, E2...) and distinguish direct observations, user reports, inference and unknowns. Preserve counterexamples, consent and confidentiality.
4. Form a small set of distinct problem hypotheses. For each, record the segment, trigger, current workaround, meaningful consequence, supporting evidence, contradicting evidence and unanswered question.
5. Compare them by observed severity, recurrence, reachability of users, confidence, fit with the developer's time and constraints. Explain the trade-offs in words. Use qualitative judgments with evidence; avoid precision that the data cannot support.
6. Select a narrow problem to investigate or explain why none is sufficiently supported yet. State the cheapest next learning step. Include a reason to abandon or reframe the problem. For interviews, consult [interview guidance](references/interviews.md).

## Output

Use [problem brief](assets/problem-brief.md). Keep the evidence ledger and hypothesis IDs reusable by market research, competitor analysis and idea validation. Return a brief in chat if file access is unavailable. Save to the user's project only when requested or appropriate to the task.

## Guardrails

- Do not present imagined personas, simulated interviews or AI-generated ideas as user evidence.
- If no observations are available, provide testable hypotheses and a research plan. Explain the limitation; do not claim a verified unmet need.
- Do not scrape private communities, collect unnecessary identifiers, or contact users without authorization.
- Do not impose Flutter, AI, accounts, subscriptions or any architecture on the problem.
- Do not begin implementation as a side effect.

## Completion check

A problem brief identifies the audience, desired outcome, existing behavior, uncertainty and next decision. The developer can trace every evidence-backed claim. State the decision status, confidence and unresolved feasibility constraints. A candidate problem is a research decision, not proof of demand.
