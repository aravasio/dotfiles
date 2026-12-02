---
name: ui-proposal
description: >-
  Create and iterate visual UI proposals for an existing product using its real
  components and complete screen context, or verify an implementation against an
  agreed proposal. Use when the user requests a visual proposal, revisions to
  one, or evidence of visual fidelity; not for every frontend change.
---

# UI Proposal

Make the proposal recognizable as part of the user's product. Preserve the
visual reference through iteration and implementation, and produce evidence
that supports exactly what you claim.

## Establish the scope

Identify the exact app, screen or journey, user problem, requested platforms,
current visual reference and requested deliverable. Distinguish exploring a
proposal from implementing it or verifying an existing implementation. Continue
within existing authorization; do not add a new approval step to work already
requested.

Inspect the repository and prior conversation before asking for information.
Ask only when a missing choice materially changes the result. State reasonable
assumptions and keep progressing on independent work.

- Honor the user's latest explicit app/platform selection. A sibling app with
  similar components is not evidence for the chosen app.
- Identify which reference the user chose, which alternatives remain exploratory,
  and which choices are your assumptions. The newest image is not automatically
  the accepted reference.
- Use the user's chosen artifact destination. Otherwise use the repository's
  existing artifact convention or a task-local folder and report its location.
- Choose relevant themes, viewport sizes and states from the task. Do not impose
  an exhaustive platform/theme/state matrix on a small request.

## Understand the product before adding UI

Find the existing screen, its actual composition, design-system components,
tokens, fonts and assets. Inspect how navigation, draft state, loading, keyboard,
scroll and the primary action work around the proposed change. Use the project's
own discovery and build instructions.

Trace the data and rules that give the UI its meaning. Separate facts established
by code or documentation from product decisions that remain open. For example,
distinguish a total balance from funds usable by the current transaction builder.
Do not promise a user action can resolve a restriction unless the implemented
journey supports that promise.

Summarize the consequential choices briefly: what users need to know, what they
can do, and why the proposed information or action belongs here. Explain a
dependency when it changes behavior. Avoid turning an engineering detail into
product copy unless it helps the product's user make a decision.

## Build a proposal in context

Reuse existing components, tokens, icons, fonts and interaction patterns. Prefer
the existing screen/template and change the smallest relevant portion. If the
product lacks a needed pattern, propose a deliberate addition rather than
silently inventing a different design language.

Show the whole relevant screen or journey: preserve surrounding fields,
navigation, header, footer, primary action and realistic dimensions. Controlled
data and an isolated host are valid for design exploration, but identify them.
An isolated component view can supplement the screen; it cannot establish the
screen's composition or the integrated app's behavior.

Start with one defensible proposal unless alternatives resolve a meaningful
tradeoff or the user requests them. Keep unfamiliar content available through
appropriate hierarchy or disclosure. Justify persistent content by its relevance
and use of space; do not assume every warning needs a banner or CTA.

Preserve entered values through local interactions. Check whether a proposed
detour has a real destination, usable return path and sensible effect on the
draft. Explain an unresolved navigation choice instead of inventing a route.

## Render, inspect and iterate

Read [references/evidence.md](references/evidence.md) when preparing captures or
assessing whether available images support a visual claim.

Capture the states that expose the design's tradeoffs. Inspect the generated
images, including the area affected by wrapping, long values or constrained
height. Test relevant interactions such as expanding details, correcting an
error, scrolling to a control and returning from a detour. Distinguish content
temporarily outside a scroll viewport from an inaccessible control or overlap.

Turn feedback into an observable change. For example, "uses too much space"
can mean keeping one useful summary row visible and revealing its explanation
on demand. Retain the user's prior decisions unless their new instruction
changes them. Explain the change and why it addresses the observation.

Save each iteration separately. Never overwrite earlier proposal images unless
the user asks. Keep a short record of the chosen reference and open decisions
so another agent can continue without reconstructing the conversation.

## Preserve fidelity through implementation

When implementing or verifying an implementation, keep the chosen reference
available and identify the source revision being evaluated. Reuse prototype
code where appropriate; check integration rather than assuming reuse guarantees
the same appearance.

Capture the integrated screen in each requested runtime. A browser at a mobile
viewport is browser evidence, not Android or iOS evidence. An emulator or
simulator is valid native-runtime evidence when identified as such. A full app
using controlled service responses is valid visual evidence when the data
boundary is stated.

Compare under equivalent theme, dimensions, data, scroll and input state.
Separate intentional design changes from defects and unverified differences.
Do not silently replace full-screen evidence with a reduced component host
after changing tools, machines or agents.

Use tests to support behavior and focused layout assertions where useful. Test
counts and source hashes do not establish visual equivalence. Record runtime,
composition and data context alongside the source revision.

If a requested runtime cannot run, complete independent work and report the
specific missing evidence and cause. Keep partial artifacts reviewable without
calling the unverified platform complete. Do not change platforms or claim a
fixture journey exercises production signing, submission or backend behavior.

## Deliver a reviewable result

Provide versioned captures, a short explanation of meaningful choices and one
evidence index. Record the reference version, evaluated source, capture method,
platform, controlled data, covered states and reproduction steps. Use an
existing repository format when one serves this purpose; avoid duplicate reports.

A proposal is complete when its full context and consequential states let the
user assess the solution, and its remaining product decisions are explicit.
Implementation verification is complete when integrated evidence covers the
requested platforms and comparison to the chosen proposal accounts for material
differences. If evidence is missing, name that remaining work.

Keep work proportionate to the request. Do not create extra app infrastructure,
request test funds, publish artifacts externally or modify a PR merely because
this skill is active; those actions require authorization in the task's scope.
