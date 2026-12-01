---
name: sdd-implement
description: Runs sdd step 3 to build settled task work or fix QA/review findings, run configured gates and update standing documents. Independent QA and code review belong to sdd-qa and sdd-review; delivery belongs to sdd-commit.
---

# sdd-implement — step 3

Read [step 3](../../../sdd/instructions/implementation/step-3-implement.md),
[testing](../../../sdd/instructions/implementation/testing.md) and
[evolution](../../../sdd/instructions/implementation/escalation.md).
Follow step-3 entry for task selection, landed settlement or recorded waiver, and the step-3 progress entry.
Read progress, grill, required plans, approved evolution and applicable standing documents.
When fixing findings, read the returning report; ask if that selection is ambiguous.

Before treating missing settlement as a prerequisite gap, apply
[sdd.step2.15](../../../sdd/instructions/implementation/step-2-settle.md#the-confirmation-and-the-commit):
an implementation request confirms the current plan and authorizes settlement followed by the build.
A missing plan or a missing/mismatched task branch remains a prerequisite gap: report it without drafting
plans, creating a branch or switching away. Open/resume and close the step-3 entry yourself.

## Work

- Resolve actual roots, execution environment and gates from
  [workspace.md](../../../sdd/workspace.md).
  Before a root's first edit, record its original starting commit under
  [sdd.changes.1](../../../sdd/instructions/implementation/changes.md#generate); retain it on re-entry.
- Take required pre-wave checkpoints under
  [sdd.commit.4](../../../sdd/instructions/implementation/cycle.md#commits) before editing.
- Build to the original plan plus approved evolution. Check current source when fixing and append dispositions
  using [the report's Dispositions section](../../../sdd/instructions/implementation/templates/report.md#dispositions).
  Every returning finding gets a disposition.
- Keep plans frozen under the evolution rules, including their narrow
  [presentation correction](../../../sdd/instructions/implementation/escalation.md#presentation-corrections) exception.
  Record adjustments and agent/person origin there.
  Only explicit human re-settlement reopens step 2.
- Test representative behavior under
  [sdd.testing.37](../../../sdd/instructions/implementation/testing.md#the-checks).
  Run each changed root's full gate and configured supplemental checks in its selected environment.
  Unconfigured, failed or unavailable required checks leave implementation incomplete; report the cause.
- Update affected standing documents. New standing rules need approval.
  Record the outcome, verification and decision summaries using the
  [progress template](../../../sdd/instructions/implementation/templates/progress.md#outcome);
  its section COMMENTS supply the output guidance.

Never claim unrun checks as passing or reject a real defect.
No delivery or push here. Undo checkpoints under sdd.commit.5 when handing back, unless told to keep them.
Preserve settlement commits and working files.
