# Requirement quality and a small worked example

## Writing checks

- Specify the behavior an actor needs under stated conditions, not the database, UI framework or API design. Include owner-mandated technical constraints as constraints, not agent architecture recommendations.
- Replace subjective descriptions such as “fast” or “secure” with an observable behavior or justified measurement in a defined scenario. Check requirements overlap, missing states, impossible combinations and unexplained additions. Numerical proposals require measurement conditions and a rationale tied to user needs. When a material number is needed but not known, document the question and block or defer the affected requirement; avoid arbitrary illustrative pass thresholds.
- For accessibility, identify applicable platform/users and relevant observable tasks (e.g., focus order, control names, perceivable error messages, text resizing). Agree applicable standards, version and target; never infer conformance from requirements alone. For privacy/security, use the product's actual data paths and roles, not a generic compliance promise.
- Keep verifiable product acceptance separate from business outcomes (e.g., an action succeeds offline vs. decreases overall packing time).

## Synthetic example: reusable offline packing list

The following fictional brief is demonstration material, not customer research or a tested product. S1: owner wants a one-person checklist app for areas with no signal, with no account or cloud service. E1: a supplied synthetic note claims a volunteer forgot an adapter after searching old messages. E2: another fictional volunteer reports paper already worked. One small note and counterexample cannot establish demand.

G1 (S1, E1): help the intended lead complete a packing check without connectivity. Proposed outcome measure: share of attempted packing runs completed without looking up another list (numerator: such runs; denominator: observed runs with the app in a future voluntary task test; baseline unknown; target pending owner agreement). No tracking requirement follows from this proposal.

Scope proposed: reuse a list, mark items, reopen a checklist offline. No accounts, sharing or cloud synchronization (S1); collaborative editing deferred. Whether starting a new run resets marks is an open decision.

| Requirement | Trace / status | Observable behavior | Planned acceptance |
| --- | --- | --- | --- |
| FR-01 | G1, S1; proposed | During an active run with airplane mode on, the lead can mark or unmark a listed item and see its changed state without reloading the list. | T-01: with a seeded list, turn airplane mode on; toggle an item twice; state changes each time and other items stay unchanged. |
| NFR-01 | G1, S1; proposed | The marks of the current run persist when the app is closed and reopened without connectivity. | T-02: offline, mark an item, close and reopen the app; prior mark remains and the list opens without a network prompt. |
| NFR-02 | S1; proposed | Checklist actions have no dependency on identity or cloud service and do not send list content outside the device. | T-03: complete the supported journey on an offline device without signing in; also inspect network behavior with synthetic list data while online to verify list content is not transmitted. |

All tests are planned, not run. Additional details and acceptance for list creation/reuse and accessible controls would need to be specified in the actual PRD. O1: reset behavior and its test remain unresolved; owner must choose before the affected reuse journey is ready. Likewise, whether device backups could export checklist data requires a platform-specific decision if no off-device content is permitted; do not treat NFR-02 as ready until resolved or explicitly narrow the scope to a slice independent of it. Preserve E2 and the limited validation status; the partial example is DRAFT (available for feedback), owner approval pending, no build authorization.

## Sources

- [NASA Systems Engineering Handbook, Appendix C: How to Write a Good Requirement](https://www.nasa.gov/reference/appendix-c-how-to-write-a-good-requirement/): guidance on clear, traceable, verifiable requirements. Adapt its principles to the size of the app, not its aerospace process.
- [W3C Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/): web content success criteria; for non-web software see [W3C WCAG2ICT](https://www.w3.org/TR/wcag2ict/), informative guidance, not normative requirements. Check applicability, version and local policy rather than using either as a blanket mobile compliance claim.
