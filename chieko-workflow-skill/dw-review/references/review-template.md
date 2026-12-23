# DEV WORKFLOW REVIEW

- Spec / tickets / ADRs:
- Review fixed point (baseline):
- Candidate HEAD:
- Diff / worktree state reviewed:
- Reviewer identity and independence:
- Review round:
- Required current gates and observed status:
- Formal approval status (if separate from this review):

## Acceptance criteria

| ID | Criterion | Result | Independent evidence / reproduction | Remaining gap |
| --- | --- | --- | --- | --- |
| AC-1 | <criterion> | pass / fail / blocked / not verified | <command, test, output, artifact, path:line> | <none or reason> |

## Standards axis (code-review)

<Repo standards and judgement-call smells; do not merge this with the Spec axis.>

## Spec axis (code-review)

<Missing requirements, scope creep, implementation contradicts the spec; quote the spec.>

## Additional review checks

- Commitment / PR scope:
- Tests and evidence quality:
- Compatibility, migration, rollback:
- Security / privacy / permissions:
- Cross-repository dependencies:
- Commit granularity and message compliance:

## Findings

- **P0 — must fix**:
  - <finding, file/symbol, input or sequence, expected/actual, failing command or minimal reprodurable steps, evidence>
- **P1 — should fix**:
  - <include the same proof when treated as blocking>
- **P2 — optional**:
- **Unconfirmed leads**: <static suspicion only; not a blocking finding>
- **Cleared / checked and not a problem**:

## Risk and decision

- Risk tier and why:
- Required independent reviewer / owner approval:
- Review rounds and convergence:
- Not validated or not executed:
- Decision: approve | changes-requested | blocked
- Next step: dw-execute (fix + new receipt) | dw-ship | return to dw-plan
