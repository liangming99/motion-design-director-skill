# Motion Pattern Catalog

Use this file when the task needs precise terminology, common motion combinations, or a pattern name that can anchor critique.

## Core Terms

### AE / Timeline

- `Keyframe`: a value recorded at a point in time.
- `Easy Ease`: AE's quick easing command; useful, but usually too generic without Graph Editor tuning.
- `Speed Graph`: graph of how fast a property changes.
- `Keyframe Influence`: how far a keyframe handle affects acceleration or deceleration.
- `Anchor Point`: the transform origin for scale/rotation.
- `Null Object`: non-rendering control layer.
- `Parenting`: one layer following another layer's transform.
- `Precomp / Nested Composition`: grouped composition used to control a motion unit.
- `Hold Keyframe`: non-interpolated state jump.
- `Expression`: JavaScript-based property control, e.g. `wiggle()`, `loopOut()`, `valueAtTime()`.

### Easing / Physical Feel

- `Ease Out`: starts fast and settles slowly; common for entrances and cursor stops.
- `Ease In`: starts slow and exits fast; common for permanent exits.
- `Ease In Out`: accelerates then decelerates; common for object-to-object travel.
- `Overshoot`: passes the target then returns; use sparingly for expressive motion.
- `Anticipation`: small opposite movement before the main action.
- `Follow Through / Overlap`: related elements finish at different times.
- `Motion Blur`: perceptual blur for fast movement.
- `Spring`: physics-like motion with stiffness/damping parameters.

### Text Motion

- `Kinetic Typography`: text as the main animated object.
- `Type-on Effect`: characters/words appear as if typed.
- `Text Animator`: AE's per-character/word/line animation system.
- `Range Selector`: controls which text units a Text Animator affects.
- `Stagger`: sequential offsets across words, cards, rows, or UI elements.
- `Scramble Text`: characters decode or shuffle into final copy.
- `Text Mask Reveal`: text appears through a moving mask or matte.

### Mask / Shape

- `Track Matte`: one layer controls another layer's visibility.
- `Alpha Matte`: visibility based on transparency.
- `Luma Matte`: visibility based on brightness.
- `Mask Reveal`: content uncovered by a moving/scaling mask.
- `Trim Paths`: animates a shape stroke's start/end.
- `Shape Morph`: path changes from one shape to another.
- `Repeater`: procedural duplication in shape layers.

### Product / UI Motion

- `UI Mockup Animation`: animated reconstruction of product screens.
- `Animated Cursor`: cursor movement used as narrative guidance.
- `Click Feedback`: visual response to a click/tap.
- `Popover`: floating menu/dialog anchored to a trigger.
- `Persistent Progress UI`: always-visible step/progress indicator.
- `Camera Push-in`: scale/camera movement to focus attention.
- `Parallax / 2.5D`: depth illusion through differential movement.
- `Match Cut`: transition linked by similar shape, position, or motion.
- `Hard Cut + Micro Fade`: quick edit with 2-4 frames of softening.

## Design System Patterns

### Google Material-like

- `Container Transform`: an element expands/contracts between two states while preserving object identity.
  - Combine: shared element + scale/position + corner-radius morph + mask reveal + content fade.
  - Use for: card to details, thumbnail to editor, file preview.
- `Shared Axis`: outgoing and incoming content move along the same axis to communicate order or depth.
  - Combine: slide + fade + scale + consistent easing.
  - Use for: wizard steps, gallery navigation, drill-in hierarchy.
- `Fade Through`: old content fades out, short gap, new content fades in.
  - Combine: opacity + micro scale + hold gap.
  - Use for: tabs, state replacement, unrelated content switches.

### Microsoft Fluent-like

- `Enter and Exit`: element appears or disappears with purpose.
  - Combine: short-distance slide + opacity + ease-out/ease-in.
- `Elevation`: depth change through shadow, scale, and z-layer.
  - Combine: shadow lift + surface movement + focus highlight.
- `Top Level Transition`: large navigation areas change with restrained fade rather than dramatic travel.
  - Combine: quick fade + subtle scale, avoid confusing hierarchy.
- `Choreography`: order and arrangement of motion.
  - Combine: hierarchy + stagger + consistent duration.

### IBM Carbon-like

- `Productive Motion`: subtle, efficient motion for task-focused interfaces.
  - Combine: short duration + low travel distance + standard/entrance/exit easing.
  - Use for: dropdowns, tables, dashboards, filters.
- `Expressive Motion`: more visible motion for important moments.
  - Combine: larger distance/scale + stronger timing contrast + status or brand emphasis.
  - Use for: notifications, page open, primary action confirmation.
- Avoid bounce/stretch/sudden stops in serious product UI unless the brand explicitly requires playfulness.

### Apple HIG-like

- `Spatial Continuity`: motion preserves where objects came from and where they go.
- `Reduce Motion Alternative`: large movement replaced by opacity, cross-fade, or highlight.
- `Direct Manipulation Feedback`: interaction produces immediate and local response.

## Common Combination Cases

### AI Prompt Flow

Use when demonstrating AI generation or automation.

- Combine: `Animated Cursor` + `Type-on Effect` + `Click Feedback` + `Processing State` + `Result Reveal` + `Persistent Progress UI`.
- AE拆法: cursor as separate layer; prompt text via Text Animator; result cards via Track Matte and Stagger; processing via looped opacity or subtle rotation.
- Critique focus: input must be readable, cursor must pause before click, generated result must appear in a paced reveal rather than all at once.

### SaaS Dashboard Onboarding

Use when showing a data/productivity interface becoming useful.

- Combine: `Stagger` + `Mask Reveal` + `Counter Motion` + `Soft Shadow` + `Productive Motion`.
- AE拆法: metrics as precomps; row/card offsets of 30-60ms; numeric text can step or cross-fade.
- Critique focus: avoid flashy bounce; preserve dense information hierarchy.

### Command Menu / Popover

Use when showing contextual tools or AI commands.

- Combine: `Popover` + `Anchor Point` + `Ease Out` + `Elevation` + `Click Feedback` + `Focus Ring`.
- AE拆法: place anchor at trigger edge; menu scale 0.96 to 1; opacity 0 to 100; option rows stagger by 2-3 frames.
- Critique focus: menu must feel attached to its trigger, not floating randomly.

### Card to Detail

Use when moving from browsing to focused content.

- Combine: `Container Transform` + `Shared Element` + `Mask Reveal` + `Content Fade`.
- AE拆法: one container precomp handles position/scale/corners; internal content fades after the container reaches 60-70% of its move.
- Critique focus: object identity must remain obvious throughout the transition.

### Logo Reveal

Use for brand openers or section bumpers.

- Combine: `Trim Paths` + `Shape Morph` + `Overshoot` + `Hold Keyframe` + `Sound Hit`.
- AE拆法: stroke path draws first; fill uses matte reveal; final mark lands with 3-5% overshoot.
- Critique focus: do not over-animate every letter; pick one signature motion idea.

### Scroll Story Sequence

Use for product websites, explainers, or reports.

- Combine: `Sticky Stack` + `Parallax` + `Progress Path` + `Cross Fade` + `Camera Push-in`.
- AE拆法: simulate scroll as a timeline; keep a persistent progress marker; transition panels with match cuts where possible.
- Web path: GSAP ScrollTrigger with pin/scrub, or native scroll-driven animations for lighter pages.
- Critique focus: motion must clarify sequence, not just make the page feel expensive.

### Notification / Toast

Use for system feedback.

- Combine: `Expressive Motion` + `Status Accent` + `Opacity` + `Short Slide` + `Auto Dismiss`.
- AE拆法: toast enters 150-240ms, holds, exits faster if permanent dismissal; status bar can reveal first.
- Critique focus: notification must be noticeable but not hijack the task.

### Reduced Motion Variant

Use for web/app deliverables or accessibility-sensitive contexts.

- Replace: large slide, zoom, parallax, spin, 3D camera.
- With: fade, cross-fade, color/status highlight, local focus ring, instant layout with opacity change.
- Critique focus: reduced motion is not "no feedback"; it preserves meaning with less vestibular load.

## Brief Phrases

- "Use a `Container Transform` so the card feels like it becomes the detail panel, not like two unrelated screens."
- "This should be `Productive Motion`: short, quiet, hierarchy-first, no bounce."
- "Use `Fade Through` here because the two content states do not have a spatial relationship."
- "The title needs `Kinetic Typography` with semantic emphasis, not equal stagger on every word."
- "The cursor path needs hover pause, click feedback, and an ease-out settle."
- "The reveal should use `Track Matte`/`Mask Reveal`, not just opacity, so the content feels intentionally uncovered."
- "Prepare a `Reduce Motion` alternative: replace camera push-in with cross-fade and focus highlight."
