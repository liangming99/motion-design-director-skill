# Motion Design Director Skill

A Codex skill for high-standard motion design direction, critique, terminology, and HTML motion mock exploration.

This skill is intended for:

- Planning new AE / motion animation work.
- Reviewing existing videos, prototypes, screenshots, or HTML mocks.
- Translating vague effects into precise motion design terminology.
- Creating comparison HTML mocks when direction is ambiguous.
- Reusing a built-in visual glossary of terms and combination cases.

## Install

Clone this repository:

```powershell
git clone https://github.com/liangming99/motion-design-director-skill.git
cd motion-design-director-skill
```

Install into Codex / Agents skills on Windows:

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.agents\skills" | Out-Null
Copy-Item -Recurse -Force ".\motion-design-director" "$env:USERPROFILE\.agents\skills\motion-design-director"
```

Install on macOS / Linux:

```bash
mkdir -p ~/.agents/skills
cp -R ./motion-design-director ~/.agents/skills/
```

Restart Codex after installation if the skill does not appear immediately.

## Usage

Invoke explicitly:

```text
Use $motion-design-director to critique this motion animation draft.
```

```text
Use $motion-design-director to create three HTML mock directions for a SaaS dashboard intro animation.
```

The skill is also model-invoked for motion design tasks because its `SKILL.md` description includes triggers for animation planning, critique, terminology, and HTML mock comparison.

## Included Assets

- `motion-design-director/SKILL.md`: main skill workflow.
- `motion-design-director/references/motion-pattern-catalog.md`: concise terminology and combination pattern reference.
- `motion-design-director/references/visual-glossary-site.md`: instructions for reusing the visual glossary site.
- `motion-design-director/assets/visual-glossary/`: local visual glossary site with motion terms, combination cases, animated demos, filters, pause controls, and bundled verification screenshots.
- `motion-design-director/scripts/open-visual-glossary.ps1`: Windows helper for opening the local visual glossary.

Open the visual glossary manually on Windows:

```powershell
.\motion-design-director\scripts\open-visual-glossary.ps1
```

Or open this file directly in a browser:

```text
motion-design-director/assets/visual-glossary/index.html
```

## Design Stance

The skill acts as a motion director rather than an agreeable assistant. It should challenge weak motion ideas, name tradeoffs clearly, and accept a user's direction only when it is coherent or explicitly mandatory.
