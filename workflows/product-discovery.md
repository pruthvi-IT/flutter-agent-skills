# Product discovery workflow

Use this guide with the four product discovery skills before investing in a new app or materially changing a feature. This Markdown file is a coordination guide. It does not automatically invoke agents, execute experiments, or approve actions.

## Choose a scope

- **Quick exploration:** frame a problem, identify a few relevant alternatives and choose one inexpensive learning step. A hobby project or demo can proceed as a clearly labeled exploration.
- **Commercial MVP:** conduct bounded market and competitor research and test the most consequential assumptions. Keep the evidence and owner decision before scoping the MVP.
- **Higher-risk products:** expand privacy, safety, feasibility and policy checks and obtain appropriate expert review before any risky experiment.

Use the developer's budget and goal. Reuse existing evidence. Skip redundant stages with an explanation. A feature request in an existing product can enter at the relevant stage.

## Steps

| Step | Skill | Input | Output | Gate |
| --- | --- | --- | --- | --- |
| 1 | [product-discovery](../skills/product-discovery/SKILL.md) | Idea, feedback or observed friction | Problem brief | Specific segment, desired outcome, current workflow and unanswered question |
| 2 | [market-research](../skills/market-research/SKILL.md) | Problem brief | Market report | Coverage, sources, limitations and plausible distribution channel |
| 3 | [competitor-analysis](../skills/competitor-analysis/SKILL.md) | Problem brief and market findings | Competitor matrix | Comparable alternatives, evidence of advantages and barriers, unknowns |
| 4 | [idea-validation](../skills/idea-validation/SKILL.md) | Research and differentiation hypotheses | Experiment plan, then results when available | Relevant method, predeclared decision rule, actual results or explicitly pending evidence |
| 5 | Developer | Artifacts above | Proceed to limited product planning / iterate / pivot / stop / defer | Owner decision and untested risks recorded |

Steps 2 and 3 may be combined or revisited when the same research answers both questions. If a relevant result already exists, use it with its provenance. A blocked research step can produce a plan; it cannot become verified evidence. If an experiment changes the target segment or proposed outcome, revisit the problem brief and affected claims.

## Suggested artifacts in an application workspace

Choose a consistent project-local folder (or keep the outputs in chat if the user prefers). Example:

```text
docs/discovery/
  problem-brief.md
  market-report.md
  competitor-matrix.md
  validation-plan.md
  decision.md
```

Each artifact can use its skill's bundled template. Give evidence and hypotheses stable IDs, carry source URLs or anonymized input locators, record dates and limits. Avoid copying sensitive notes into a public repo. Preserve original thresholds and owner decisions with date/revision. Keep research notes distinct from approved product requirements.

Recommended status values: `planned`, `in-progress`, `completed-with-evidence`, `blocked`, and `skipped-with-reason`. Use these as descriptive labels, not as automatic gates. The owner can choose a small exploratory build despite uncertainty; label it accordingly.

## Agent handoff

Start in a research-capable agent. Make only authorized use of the user's documents and external sources. Ask the agent to load the relevant skill directory and produce the specific artifact. Review the result before passing it forward.

Example prompt:

> Use the product-discovery workflow for an app idea I am exploring. First use product-discovery. Separate my assumptions from observations and produce a problem brief. Then reuse its evidence in market-research and competitor-analysis where research access permits. Use idea-validation to propose the smallest appropriate experiment. Report pending evidence and recommend a next decision. Do not start implementation or contact users without my authorization.

When moving from ChatGPT to an IDE agent such as Gemini, share the approved problem, evidence summary, constraints, experiment status and owner decisions. These are inputs to product planning, feature specifications and technical design. The coding agent should not infer approval or begin implementation merely because the documents exist.

If only one skill is installed, it can still operate independently. Load the others when wanted. Tool setup differs by client.

## Worked example

See [a synthetic discovery walkthrough](../docs/DISCOVERY_EXAMPLE.md) for the flow without live market claims.
