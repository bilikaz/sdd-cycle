# Types placement: `types.ts` holds vocabulary

**Rule.** Every folder with a shared contract has a `types.ts` — but it holds
*vocabulary* (names multiple modules must speak), not every type in the folder.
Domain behavior belongs to its owning class; `types.ts` holds the shared type vocabulary, not free domain
functions.

## Promotion test — a type moves to `types.ts` when ANY of:

1. **Two-importer rule** — imported *by name* from 2+ modules in the folder.
2. **Boundary rule** — imported from outside the folder; it is the folder's public
   contract.
3. **Family rule** — structurally connected to types that qualify above; families
   move together (a request root type rides with the message/tool-call shapes it
   composes — splitting one vocabulary across files scatters it).

## Stays beside its behavior when BOTH hold:

1. **No name consumers** — its only use is structural: a parameter type checked via
   object literals, an inferred return type, a throw nobody catches by type, or an
   unexported internal.
2. **Single-owner change cycle** — it describes one function's surface or internals
   and should change freely whenever that function does.

## Why

Placement communicates **blast radius**. `types.ts` says "shared and stable —
changing me ripples outward"; colocation says "mine — changes freely with its
function". Filing single-owner types in `types.ts` breaks both signals: readers need
two files to understand one function, editors treat local changes with false
caution, and the contract file degrades into a junk drawer that no longer answers
"what is this subsystem's vocabulary".

Note the parameter/return asymmetry: callers pass object literals (parameter types
acquire no import sites) but *name* result types when passing them onward — so a
function's result type often promotes while its args type stays put. That's the
rule working, not an inconsistency.

## Where behavior lives

Domain predicates, dispatch rules and orchestration are members of their owning class, including when several
modules use them. A domain rule with no instance dependencies is a static member. Dependency-bearing assembly
and I/O are methods of the class holding those dependencies. Their shared types still promote under the tests
above; placing a type in `types.ts` does not move its behavior there.

A pure domain rule used by both UI and server belongs to a browser-safe owning class in a shared module, with
static members. Both sides import that class; its module carries no server dependencies. Shared types follow
the promotion tests above.

Only domain-neutral argument-only utilities may remain free functions. A utility used by several sibling modules
may live in `shared.ts`; a single-consumer utility stays beside its consumer. Domain contracts are never placed
in `shared.ts`.

## Crossing a package boundary: `import type` is a compile-time edge, not a runtime one

A type can cross a package boundary **without** creating a runtime dependency. When
module A needs only *types* from B — but B already depends on A at runtime, or you
simply don't want A to load B — import them with `import type`, which erases at
build/run time (a value import is a runtime edge; a type import is only a
compile-time edge). A then speaks B's vocabulary at the type level while staying
runtime-independent of it: **no cycle, no load-order coupling.** The canonical shape
is dependency injection — A's functions accept a B-typed handle as a parameter
(`import type { Handle } from "b"`) and never construct or import B's runtime.

Declare the dependency as **type-only** (a dev/`peer` dependency, per the toolchain)
so the manifest reflects reality: A needs B's *types*, not its *code*. Reach for this
whenever a lower layer must be typed against a higher-layer contract it must not load
— it turns a would-be cycle into a one-directional runtime graph.
