---
name: sdd-planner
description: Coordinates an explicitly requested drafting and plan-review loop for an existing task. Defaults to five review dispatches, then prioritizes outstanding choices. Presents actual documents for confirmation before settlement; builds nothing.
---

# sdd-planner

Run [sdd-plan's procedure](../sdd-plan/SKILL.md) yourself and delegate independent reviews to fresh
[sdd-plan-review](../sdd-plan-review/SKILL.md) leads. Drafting, user questions and confirmation stay here.
This file owns the loop and its stops.

## Entry and resume

- Require the user's request for this role or its loop. A single-step request or an agent's own invocation
  supplies no delegation; otherwise name `sdd-plan` and stop.
- **Mandatory before any task edit or delegation:** personally read the complete current convention set for
  every participating repository, including project-specific additions and named exceptions, to learn the
  conventions that govern the work. Read the bodies in full; indexes, search excerpts and a delegate's coverage
  do not substitute for this read. Report any contradictions you happen to notice while reading, citing the
  conflicting passages.
- Read [the cycle](../../../sdd/instructions/implementation/cycle.md) and
  [step-2 entry](../../../sdd/instructions/implementation/step-2-settle.md#entry).
  Satisfy prerequisites before any write. An unfinished initial grill names `sdd-grill` and stops;
  after implementation begins, require explicit human re-settlement.
- Record delegation as a verbatim G-row in grill.md. Keep the run's state in the task's `report.md`: a
  `## Planner run` table — State (`active` · `handed-back` · `settled`) · Limit · Dispatched · In flight — and under
  it a `Reviews:` list, one line per returned report with its Summary counts only. A standalone `sdd-plan` knows
  nothing of this file; while your run is active, you are step 2's only writer.
- You run step 2, so you write its entries. Each plan-review lead writes its own review entry under
  [sdd.progress.6](../../../sdd/instructions/implementation/cycle.md#progressmd), closing your open step-2 entry;
  on its return, open a new step-2 entry for the dispositions. Waiting for guidance or confirmation stays within
  the current step-2 entry.
- Give each plan-review lead the task and the current documents only; it treats your request as a user's.
- A decision needed to go on is a Guidance pause; a choice that can wait is disposed **named** and presented with
  the documents. Present outstanding choices only at presentation, never between review waves.
- Default to **five review dispatches per delegated run**, unless the user instructs another limit.
  Start a new run at zero; resume an active run's saved count. Increment before dispatch, including
  replacement leads and confirmation rechecks. Record the in-flight lead/report so a resumed session can
  identify it. Read reports/dispositions under sdd.step2.10; do not repeat completed work merely on resume.
  An unreachable in-flight lead follows Review failure below.

## Draft and review

Draft from the ledger under step 2 and the
[implementation template](../../../sdd/instructions/implementation/templates/implementation.md).
Delegate each review to a fresh lead with the task path and current documents.
Read its verified report. As the plan's fixer, check relevant current material while applying corrections
under [sdd.cycle.6](../../../sdd/instructions/implementation/cycle.md#finding-verification).
Append dispositions under sdd.step2.10.

Apply factual corrections as one batch, then review the changed documents once, within the run limit.
Do not review each individual edit or re-review unchanged documents already clean after valid dispositions.
Never reject a real defect, hide a known error as an optional choice, or make implementation checkpoints.

Handle Proposals and Alternatives under their template COMMENTS guidance:
a valid open choice with one consistent option in the body can wait for presentation.
A decision needed to continue drafting or remove a genuine defect goes to Guidance.
Ask no decision questions between review waves.

## Pauses and stops

- **Clean:** current documents satisfy
  [sdd.cycle.5](../../../sdd/instructions/implementation/cycle.md#review-cleanliness).
  Proceed to presentation.
- **Limit:** stop dispatching at the configured limit. Prioritize presenting and resolving the Proposals
  and Alternatives gathered so far, then identify remaining findings. Do not automatically start another
  correction wave. If the current documents are reviewed and clean, proceed to confirmation.
  If user rulings change them, record/apply those rulings and hand back the outstanding review.
  Further dispatch needs the user's instruction to continue or extend the limit.
- **Guidance:** a decision prevents a consistent draft or leaves a genuine defect unresolved.
  Record it in the register with what it blocks and ask the user before another dispatch. Keep the run
  active while waiting. When the user answers, record and apply the ruling, then continue the delegated
  process within its saved review allowance; require no separate instruction to continue.
  A valid open Proposal or Alternative alone is not this pause.
- **Cycling:** the same defects recur without progress or fixes reverse one another.
  Hand back the issue and needed ruling; valid alternatives belong in the template's choice sections.
- **Review failure:** return a repairable coverage gap to the original lead under sdd.cycle.6;
  this is follow-up, not another dispatch or another source-verification pass.
  A failed, unreachable or nonresponsive lead gets one counted replacement within the limit if review
  remains possible. If no report can be obtained, or the lead reports unavailable evidence/capability,
  hand back the gap. Never call incomplete coverage clean or wait indefinitely for an unavailable lead.

On hand-back, persist unresolved choices/findings in the plan or register and link them in the reply.
Mark the run handed-back and leave step 2 current; no separate occasion entry under
[sdd.progress.5](../../../sdd/instructions/implementation/cycle.md#progressmd).
Waiting for guidance, choices or document confirmation keeps the run active. Answering a pending question
resumes the already delegated process; a Guidance pause does not end that delegation or reset the saved
dispatch count. If a run was marked handed-back only because it awaited that answer, restore it to active
and continue with its saved count. Actual hand-back or settlement ends the run; a later instruction to start
a new run supplies a new allowance. An answer alone does not replenish an exhausted review allowance.

## Present and settle

Apply [sdd.step2.15](../../../sdd/instructions/implementation/step-2-settle.md#the-confirmation-and-the-commit)
when the user requests implementation. Otherwise follow the presentation sequence below.

1. Present outstanding Proposals and Alternatives and ask about each separately. A choice ruling is not
   final document confirmation. Record rulings in `grill.md`, apply them and remove resolved choices.
2. If rulings change the documents, review the batch within the remaining allowance.
   At the limit, hand back the changed, unreviewed documents; never settle them on the old verdict.
   A clean confirmation recheck continues to item 3 without reasking resolved choices.
3. Present the actual documents and settlement paths under sdd.step2.5–6, honoring recorded waivers.
   Only the user's confirmation that the presented documents cover the ledger authorizes settlement.
4. Mark the run settled, close step 2 and commit the canonical settlement paths under sdd.commit.1.
   If the commit fails, restore active run/progress state and report incomplete settlement.
   Otherwise report settlement and stop, unless implementation is authorized under sdd.step2.15;
   then continue through [sdd-implement](../sdd-implement/SKILL.md) in the same turn.

An edit after presentation needs the same review and presentation checks before confirmation.
Building belongs to sdd-implement. Never deliver or push here, or reopen a built task's plan without
explicit human re-settlement.
