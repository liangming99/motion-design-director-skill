# Visual Glossary Site

Use this reference when the user needs a visual learning aid, motion example library, or HTML mock direction based on the motion terminology site.

## Asset

- Local asset directory: `assets/visual-glossary/`
- Entry file: `assets/visual-glossary/index.html`
- Open helper: `scripts/open-visual-glossary.ps1`
- Source artifact copied from: `outputs/ae-motion-terms/index.html`
- Contents: 38 basic motion terms, 12 combination cases, 8 reference links, search/filter controls, pause control, CSS/SVG motion demos, and bundled verification screenshots.

## How to Reuse

- For terminology questions, prefer [motion-pattern-catalog.md](motion-pattern-catalog.md) first because it is concise and context-friendly.
- For visual comparison or mock requests, inspect or copy patterns from `assets/visual-glossary/index.html`.
- When the user wants to see examples manually, open `assets/visual-glossary/index.html`. On Windows, run `scripts/open-visual-glossary.ps1`.
- For a new HTML mock, reuse the site's structure only when it helps: filter bar, case cards, animated preview stage, pause/reset controls, and compact Chinese explanations.
- Do not paste the whole site into the answer. Reference it as a local asset or adapt the relevant pattern into a new mock.
- If the workspace already has a newer `outputs/ae-motion-terms/index.html`, compare timestamps before copying from the skill asset.
- Keep `assets/visual-glossary/` as a whole directory. If future versions add CSS, JS, images, fonts, or nested pages, copy the whole directory rather than only `index.html`.

## Useful Sections

- `source-strip`: external reference cards for Google Material, Fluent, Carbon, Apple HIG, easing tools, and glossary sites.
- `caseStudies`: combination cases such as Container Transform, Shared Axis, Fade Through, AI Prompt Flow, Dashboard Onboarding, Logo Reveal, and Scroll Story Sequence.
- `terms`: basic motion terms across AE Timeline, Motion Curves, Text Motion, Mask/Shape, UI Product Demo, and other implementation paths.
- `caseDemoTemplates` and `demoTemplates`: small CSS/SVG visualizations suitable for adapting into quick comparison mocks.

## Reuse Rules

- Keep the visual glossary as a source of patterns, not as a rigid template.
- When adapting a demo, preserve the professional term labels and the Chinese explanation format.
- For user-facing mocks, include 2-4 variants with visible differences in motion logic, not cosmetic color swaps.
- Verify adapted HTML in a browser, with screenshots at desktop and mobile widths when layout matters.
