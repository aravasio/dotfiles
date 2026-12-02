# Visual evidence

Use this reference when planning captures, inspecting their results, or comparing
an implementation with a proposal. Choose only the detail the task needs.

## Match evidence to the claim

Two independent facts describe a capture: what code/composition ran, and where
its data came from. Record both. Neither "real components" nor "real data"
alone establishes that the product's integrated screen ran.

| Capture | Supports | Does not establish by itself |
| --- | --- | --- |
| Isolated component | Local appearance and tested component interactions | Screen composition, app navigation, footer/scroll integration |
| Full screen/template in a controlled host | Design composition and tested states in that host | Integrated app behavior or another platform's rendering |
| Integrated app in browser, extension, emulator, simulator or device | Rendering and exercised journey in that identified runtime | Unexercised behavior, other runtimes or real backend outcomes when responses are fixtures |

An extension build must actually load as an extension to establish extension
behavior. A web page with an extension-sized viewport is useful preview evidence
but does not establish extension execution. Native simulator/emulator captures
must come from the native app, not a screenshot of a browser-sized preview.

Use controlled data when it makes consequential states reproducible. Identify
the boundary, such as fixed API responses or seeded test storage. Prefer the
existing product's fixture or provider seams when available. Keep production
screen and navigation code intact for an integrated-screen claim. If a capture
requires substituting a screen or navigation root, describe the resulting scope.
Do not label simulated transactions as on-chain tests.

## Choose useful states

Choose states that answer the product question or expose a plausible layout
problem. Examples include a normal value, expanded details, long text, loading,
empty content, a blocking error and recovery. Do not capture all of these unless
they matter to the change.

For a form with a balance disclosure, useful comparisons may include:

- Details closed with the same recipient and amount as the expanded capture.
- Details open, showing how the explanation affects the rest of the form.
- An amount that triggers the relevant validation error.
- Recovery through editing or Max, confirming that errors and draft state update.
- A scrolled view if the critical control starts outside the viewport.

These are examples, not wallet-specific requirements for other products.

## Control capture conditions

Record conditions that can change appearance:

- Platform/runtime and device, emulator, simulator or browser version.
- App build/source revision and selected visual reference.
- Viewport in logical pixels and output scale/device pixel ratio.
- Theme, language, relevant content and fixed data.
- Scroll position and keyboard, focus or validation state when relevant.

Use comparable conditions for before/after images. Native platforms can have
legitimate differences; evaluate the product's intended behavior and patterns
rather than imposing identical pixels across platforms.

Wait for the expected screen state, fonts, icons and images. Confirm meaningful
loading has settled using observable state instead of arbitrary long sleeps.
Capture with the intended focus state: a keyboard focus outline can change an
image without indicating a design regression. Preserve focused captures when
keyboard behavior is what is being evaluated.

Take full-screen captures for context. Crops may supplement them when they make
a specific detail easier to inspect. Keep raw captures available if producing
annotated comparisons; label previews and fixtures in the evidence index or
artifact metadata so the product UI remains readable.

## Inspect before presenting

Open the actual images. Check the aspects affected by the change:

- The screen still uses the product's fonts, assets, tokens and hierarchy.
- The user's important information and action remain easy to locate.
- Long content wraps without covering values or controls.
- Details can open/close without clearing unrelated input.
- The header/footer and scroll area interact correctly at the chosen height.
- Controls can be reached; scrolling does not leave them permanently obscured.
- Keyboard or validation changes do not block the next required action.

Geometry assertions can support specific findings, such as an error bounding box
starting below the amount row. They cannot replace inspecting the composition.
Do not hide a failing layout by widening the capture or dropping surrounding UI.
If dimensions change for a legitimate reason, record it and keep a comparable
capture where possible.

## Preserve iterations and handoffs

Use the destination and version convention the user or repository specifies.
Otherwise a small structure is sufficient:

```text
<task>/
  v1/
  v2/
  implementation-<date>/
    <platform>/
    evidence.md
```

Create folders only for actual captures. Use filenames that identify state and,
when needed, theme or size. Keep previous versions unchanged unless the user
requests replacement. Record which version was selected and the evidence of
that selection; do not turn a proposal into an accepted design by inference.

A single index can contain the following facts in prose or a compact table:

```text
Visual reference: <chosen proposal/version, or exploratory>
Evaluated source: <commit and relevant uncommitted changes>
Capture: <file, platform/runtime, device/viewport, theme, state>
Composition: <integrated app, full-screen preview, or isolated component>
Data: <live, fixture service responses, seeded storage, or local component props>
Exercised: <interactions actually performed>
Comparison: <matched aspects, intentional differences, outstanding defects>
Remaining evidence: <specific gaps, or none>
Reproduce: <project commands, fixture setup, route and relevant settings>
```

Build and source hashes can help bind evidence to a revision when artifacts move
between environments. Use them when they improve traceability, not as a substitute
for verifying the rendered screen. Keep credentials and recovery material out of
the index and captures; use the project's existing test-data conventions.

For a handoff, preserve the proposal and capture instructions with enough context
to reproduce the same journey. An agent receiving the task must not substitute
an easier isolated view while retaining a claim about the complete screen.
