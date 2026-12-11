# sdd step 2 — Settling

Step 2 writes the task's two settled documents from the ledger: `task.md` is *what and why*,
`implementation.md` is *how*. Later re-settlement follows
[the human-only re-entry rule](escalation.md#re-entering-sdd-step-2).

The step entry point is [sdd-plan](../../../.agents/skills/sdd-plan/SKILL.md).

## Entry

- **sdd.step2.11.** Use the task named by the user, otherwise the task matching the current branch,
  otherwise the sole task with step 2 open. Ask if the result is absent or ambiguous; never pick the first
  open task or create a folder here. Read `progress.md`, `grill.md` and any existing `task.md`,
  `implementation.md` and `evolution.md`. Initial planning requires a completed step 1 with resolved scope
  or bug citations. If that prerequisite is missing, name `sdd-grill` and stop before changing progress or drafting.
  After implementation begins, require explicit human re-settlement under sdd.escalation.8.
  Verify the task branch before edits; report a mismatch and stop without switching or creating a branch.
  Open or resume one step-2 progress entry; a plan review closes it and the disposal that follows opens a new one ([sdd.progress.6](cycle.md#progressmd)).
  Questions arising during planning add ledger answers within this entry, without opening
  step 1 again.
  Apply [sdd.step1.19](step-1-grilling.md#the-interview) to discussed and recorded decisions before drafting
  and settlement; a conflict found here remains a step-2 question until the user settles it.
- **sdd.step2.12.** Populate relevant sections of [workspace.md](../../workspace.md) from the setup answers in
  the ledger and verified project configuration. Do not invent hosts, commands, remotes or project-document
  homes. Keep unknown values unconfigured and unused sections explicitly not applicable. Existing standing
  documents are read when relevant; their absence in a new project is not a reason to invent their content.
  Establish the homes needed for approved rulings held during the initial grill and land that content under
  [single-source rule 5](../documentation/single-source.md#the-rule); do not create an unused set of documents.

## `task.md` — the intent

Write from the [task template](templates/task.md), following the COMMENTS beside its fields and sections.

- **sdd.step2.1.** A done-when quotes its ledger row verbatim — numbers, orderings and negatives as answered,
  never softened into prose. On a bug it quotes the cited source.
- **sdd.step2.2.** Account for every applicable ledger ruling in the intent or link its canonical
  standing definition. Cite the G-n so coverage can be checked against the ledger.

## `implementation.md` — the guide

Written against the confirmed `task.md`: what will be made, concretely enough to review before it is built. Its
structure and content guidance live in the [implementation template](templates/implementation.md).
Diagrams and tables follow [format.md](../documentation/format.md). One home per fact: a rule, a table or a name
that already lives in one of [the standing documents](../../workspace.md#standing-documents) is linked, never restated
([single-source.md](../documentation/single-source.md)).

- **sdd.step2.3.** `implementation.md` covers the target behavior, design and verification for every
  decision and done-when in `task.md`, respecting its scope boundaries. Include the mandatory
  [Files section](templates/implementation.md#files) for the user's review and validation at settlement.
  Close gaps before presenting the document. Implementation follows the agreed design and file plan;
  adjustments follow [evolution](escalation.md#evolution).
- **sdd.step2.13.** Before writing code examples, check the planned structure against the project's
  conventions index: for every new unit of logic, name the convention that decides its form — the kind of
  class or module it is, where it lives and how it is registered and reached — and draw it that way from
  the first draft. An existing example that differs from a convention does not license the difference. A
  form no convention covers is asked of the user as a planning question, never settled by the nearest
  existing example.
- **sdd.step2.4.** The settlement commit freezes both documents. Later changes follow
  [evolution and human-only re-settlement](escalation.md), including the narrow
  [presentation correction](escalation.md#presentation-corrections) exception;
  neither a finding nor changed scope automatically reopens them.

## Disposing of a plan review

- **sdd.step2.10.** Review runs only on request under sdd.cycle.1. With no report, skip disposal; planning
  launches no review on its own, and a requested review belongs to `sdd-plan-review`. Otherwise read the highest
  review round, `plan-review/round<x>/review.md` ([step-plan-review.md](step-plan-review.md)). Read that round
  and any earlier round with unfinished dispositions; file modification times do not determine review order.
  Every finding takes exactly one
  disposition before the documents are presented: **fixed** — `task.md` or `implementation.md` edited in place, one
  right answer inside the ledger · **grilled** — the remedy carries a decision: a question to the user, its answer
  a ledger row, then fixed · **rejected** — only when the finding is not a defect · **registered** — a row in
  `open-questions.md` · **named** — a choice that can wait, moved to the documents' Proposals or
  Alternatives for the user's ruling when the documents are presented. A decision needed to go on is asked;
  a ruling is never invented, and **grilled** is used only once the user has answered. A real defect is never
  rejected. Append dispositions using the
  [report template's Dispositions section](templates/report.md#dispositions). A review of already committed documents follows
  sdd.step2.4; it does not itself authorize re-settlement.
  If all blocker, major and warning claims are verified non-defects and rejected with reasons, coverage is
  complete and the plan is unchanged, the review is clean after dispositions; proceed to presentation without
  re-reviewing unchanged documents. Registered or named blocking findings and coverage gaps still prevent
  a clean result. Finding verification follows [sdd.cycle.6](cycle.md#finding-verification).
- **sdd.step2.14.** **Fixed** never adds what the ledger did not settle. A remedy that introduces a failure
  scenario the grill did not debate, or a protection for one — a guard, a validation, a lock, a probe, a
  timeout, a recovery path, a stored field — is **named**: it is written under the documents' Proposals or
  Alternatives and waits for the user's ruling. It never enters the plan's body as a solution, whatever
  the finding's severity. A finding that challenges a stored configuration value beyond its type and
  shape validation is **rejected** under the project's configuration convention.

## The confirmation and the commit

- **sdd.step2.5.** Present the documents themselves, never a summary. Only the user's word that a document
  covers the ledger confirms it; a nod at a summary is not that word. An implementation request is
  confirmation under sdd.step2.15.
  Resolve remaining Proposals and Alternatives with the user first, recording the rulings and applying
  them under the [implementation template's choice guidance](templates/implementation.md).
  A choice ruling is not final document confirmation; present the updated
  documents for that confirmation after the choices are resolved.
- **sdd.step2.6.** On the confirmation, close the step-2 entry and make the settlement commit using the
  canonical path boundary in [cycle.md](cycle.md), sdd.commit.1. Stop after reporting settlement unless
  the user also authorized implementation under sdd.step2.15. A further planning cycle needs its own instruction.
- **sdd.step2.7.** A re-entry edits the existing `task.md` and `implementation.md` in place: append what is
  newly settled and align what it supersedes. Never a parallel document, and never a separate fix document.
- **sdd.step2.8.** Settlement and building are separate actions; the user may authorize both together
  under sdd.step2.15. Otherwise this step builds nothing.
- **sdd.step2.9.** A **refactor**, an **R&D** task or a **debug session** — one whose shape the build itself
  discovers, because it evolves as it is built or as the investigation finds the cause — may settle `task.md` alone, without `implementation.md`, when the user says so. The
  waiver is a ledger row in the user's words; `task.md` is then the freeze, `sdd step 3` builds to it and the
  ledger, and every shape the build settles is an `evolution.md` row, each round's outcome in `progress.md`. The
  agent never waives it on its own. A **refactor walk** — the user inspecting the code and pointing at issues, fixed
  on the fly — settles neither document: its issue record follows the evolution template, with user rulings
  in `grill.md` and its waiver the ledger's first row. Step 3 opens on that row and each round closes with the gate.
- **sdd.step2.15.** When a current plan exists, a user instruction to start implementation — for example,
  "start implementation", "implement now" or "sdd step 3" — confirms that plan and authorizes its
  settlement followed immediately by implementation. Record the instruction in `grill.md`, close step 2,
  show and commit the settlement paths under sdd.commit.1 and enter step 3 in the same turn; do not wait
  for another reply after showing the paths, ask for another confirmation
  or require a separate `sdd-plan` invocation because the settlement commit is missing. Confirmation
  accepts the option carried by the plan's body for any open Proposal or Alternative. If a choice has no
  carried option or an essential input is missing, ask only for that information and continue work that
  does not depend on it. Missing plan documents are still a prerequisite gap. Settlement failure prevents
  dependent implementation; report the actual failure. This instruction authorizes no delivery or push.
