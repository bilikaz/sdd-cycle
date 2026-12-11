# UI components: compose components, never raw markup

**Rule.** Every visual element is a component of the design system; a page or screen **composes**
those components and never hand-rolls markup. When a visual need has no component yet, the component
is built in the design system first, then used.

## Rules

1. **No raw markup in pages.** Headings, paragraphs, lists, cards, grids, buttons, chips, quotes, code
   blocks, media blocks, nav, footers — each is a component. A raw element tag in a page module is a
   defect.
2. **A page contributes state, data wiring and screen composition.** Its page-private logical components
   follow [screens](screens.md) rule 3; their shared UI building blocks follow rules 16–17.
3. **A visual defect is fixed in the owning component, never at the call site.** No one-off utility
   class, no inline `style`, no per-page patch — one fix corrects every page at once. A genuinely
   data-driven value (a brand colour that comes from data) is a prop of the component that renders it.
4. **Presentational components are props-in and dependency-free.** They use relative imports, read no
   configuration, and fetch no data, so they stay portable and testable in isolation.
5. **A page module imports no stylesheet.** The component owns its classes; a page that needs a new
   look gets a component change or a new component.

## Enforcement

A rule a reviewer must remember is a rule an agent breaks; each of these makes a breach fail the build.

6. **Sealed public props.** The design system's public components omit `className` and `style` from their
   props — compound parts too — so a call-site patch is a type error, not a review comment. Internally the
   design system composes its raw pieces freely.
7. **One import door.** Consumers import the design system from its one named package entry and its theme
   entry points only; the tiers hold no doors and no package entry (a package's entries are its `exports`
   keys, [one-door](one-door.md)) resolves to their files — the tiers are named only at the one door — so the
   raw, unsealed source cannot be reached.
8. **The composition check.** A lint rule over every consumer source file — stories included, no exempt
   folder — fails on any intrinsic HTML element, `className` or `style`. The only place markup may exist is
   the design system itself; even the document root is one of its layouts. An app that is not a design-system
   consumer — framework-free, importing `@template/core` only — may hand-write its few pages, coloured with the
   design system's token values.
9. **The tier check.** The design-system tiers exist in exactly one place. A consumer or feature module
   holding its own copy of those tiers fails the build. Feature-specific ownership follows rule 17;
   a private `ui/` folder does not turn a dedicated screen composition into a shared element.
10. **Promotion, never a copy.** When another feature needs an existing universal element, composite or
    layout unchanged, move it into its owning design-system tier; features never import each other or
    maintain second copies. Similar compositions follow rule 15 rather than being promoted together.

## Shape

11. **A primitive is one element with named options.** Its whole look is its props (`<Input label error size
    startIcon>`): a form control carries its own label, description, error message, icons and size; no second
    piece dresses it. Primitives expose a consistent **small, medium and large** size scale; an existing
    `default` option names the medium size. Variants, sizes and icon options extend that same primitive.
    How it lines up beside its neighbours is a layout's job, never a primitive's option.
12. **The design system holds what the screens use.** A piece arrives with the first screen that needs it, not
    ahead of it; an unused piece is removed. A smaller set is one an agent can learn whole.
13. **Extend before adding.** A need that looks like an existing piece becomes a named option on that piece.
    A new piece is added only when its **shape** differs (its layout, not its content), and the change that
    adds it names the existing piece it was checked against. Content alone does not define a shared piece:
    session data goes into `ActionRowList`; screen-specific logic follows rule 16.
14. **A form is a piece only when it is shared** — used unchanged by two or more screens or apps and
    qualifying under rule 17. A one-screen, one-app form belongs to its screen or a page-private logical
    component, composed from `Form` and the primitives. It gets no separate shared-tier entry; extraction
    follows rules 13 and 17.
15. **Shared means identical, not similar.** A piece must first qualify for a shared tier under rule 17,
    and every layer and screen that uses it takes it as-is. When it is likely to drift between layers or screens
    (other labels, other explanations, other blocks), each screen composes its own from the package's pieces
    instead of coupling the compositions through one shared piece.
16. **Screens and their logical parts compose catalogued UI.** Every design-system primitive, component,
    composite or layout they consume has a Storybook story. Page decomposition follows
    [screens](screens.md) rule 3; story ownership for those logical components follows
    [story-catalog](story-catalog.md) rule 7. A missing reusable visual shape is added to its owning
    design-system tier with stories before use. The markup and styling restrictions in rules 1 and 8
    also apply inside page-private logical components.
17. **Shared tiers describe universal reuse.** A **component** is a bare, standalone reusable element with
    its own element-level behavior, such as a table or modal. A **composite** combines primitives and
    components into a universal reusable unit, such as a table with filters, Reset and pagination,
    navigation, or action rows. A **layout** arranges arbitrary content, such as Stack, Grid or Tabs.
    A **page layout** provides reusable slots for a heading, actions, sidebar, content or footer;
    it chooses no domain-specific fields or business workflow. **Skeleton** names a loading placeholder.
    **Screens never belong in `packages/ui`.** Every screen, including login, and its dedicated view belong
    to the owning application under `apps/<app>/`. Its product-specific tables, result dialogs and forms
    are screen compositions, which may split into page-private logical components
    ([screens](screens.md) rule 3). These private files and named exports remain available to their owning
    page; they get no separate shared-tier entries. Reusable authentication controls or forms qualify for
    shared tiers by the same rules as other elements. A screen view having a story does not make it shared
    or change its application ownership ([story-catalog](story-catalog.md) rule 7).

## Why

UI repetition is inherent — the same button, card and field recur on every screen. When pages hand-roll
markup, each occurrence drifts a little, a fix has to be applied N times, and the design system stops
being the source of truth for what the product looks like. Composing one set of components keeps the
looks single-sourced: a defect is fixed once, and the fix reaches every page.
