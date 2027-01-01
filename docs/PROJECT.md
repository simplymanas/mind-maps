# About this project

**mind-maps** is a personal knowledge base of software engineering topics, drawn as mind maps.
Each map is a set of notes taken while reading articles and books or attending trainings, organised
around one central topic so it can be revised quickly later.

> Mindmaps are beautiful and helpful in taking notes. When you read them later, you will thank yourself.

The maps are published on GitHub so anyone can use them as a revision sheet or a starting point for
learning a topic.

## Audience

- **Developers** preparing for interviews, certifications or design discussions.
- **Learners** who want a one-page overview of a topic before going deep.
- **The author**, as a revision tool and a record of what has been learnt.

## What is in the repo

```
mind-maps/
├── README.md          Gallery of all maps (the page most visitors see)
├── LICENSE            GPL-3.0
├── docs/
│   ├── PROJECT.md     This document
│   └── BACKLOG.md     Maps planned next, in priority order
├── software/          The maps: sources and exported images / PDFs
└── tools/
    └── mindmap.py     Turns an outline into a FreeMind map and renders it to SVG / PNG / Markdown
```

### Current maps

| Map | Files in `software/` | Editable source |
|---|---|---|
| SOLID Principle | `SOLID-Principle.png` | no |
| Software Design Concepts | `SoftwareDesignConcepts.png` | no |
| Spring Framework | `SpringFramework.png` | no |
| AWS Technical Essentials | `AWS-TechnicalEssentials.png` | no |
| Architecting on AWS | `ArchitectingOnAWS.png` | no |
| Caching | `Caching.png` | no |
| How Web Works | `HowWebWorks.png` | no |
| Security Must Know (Parts 1 and 2, plus full PDF) | `SecurityMustKnow-Part1.png`, `-Part2.png`, `SecurityMustKnowFull.pdf` | no |
| Code Quality | `CodeQualityByManas.png`, `CodeQualityMindmap.pdf` | no |
| Choose a Right Data Store | `ChooseARightDataStore.pdf` | no |
| Software Developer | `Software Developer.pdf` (hidden from the README for now) | no |
| **Large Language Models (LLM)** | `LargeLanguageModels.png`, `.svg`, `.md` | **yes**: `LargeLanguageModels.mm` |
| **Evals: evaluating LLM apps** | `LLMEvals.png`, `.svg`, `.md` | **yes**: `LLMEvals.mm` |

The older maps were drawn in [FreeMind](https://freemind.sourceforge.io/) and only their exports were
committed. The LLM map is the first one with its source in the repo, so it can be edited and
re-rendered. Every new map should follow that pattern.

## Visual conventions

The maps share one look, which the render tool reproduces:

| Element | Style |
|---|---|
| Central topic | Black text in an ellipse |
| Level 1 (main branches) | Blue, largest text, thick grey branch |
| Level 2 | Green |
| Level 3 | Dark red |
| Level 4 and deeper | Black, smallest text |
| Every node | Text sits on an underline, joined to its parent by a curved grey line |
| Layout | Main branches split between the left and right of the centre |
| Last branch | **Note By**: the author's handle and the repo link |

Writing style: short phrases rather than sentences, one idea per node, and keep maps to about four
levels deep.

**File names** use PascalCase with no spaces, such as `LargeLanguageModels.mm`. All files for one map
share the same base name.

## How to add a new map

1. **Pick a topic** from [BACKLOG.md](BACKLOG.md) and move it to *In progress*.
2. **Write an outline**: a plain text file, two spaces per level, central topic on the first line.
   Put `[L] ` or `[R] ` before a main branch to choose its side; leave it off to balance sides
   automatically. Use `\n` inside a line to break long text.
   ```
   Caching
     [R] Definition
       time-space trade-off
     [L] Eviction policy
       LRU
       LFU
   ```
3. **Convert it to a FreeMind map** (optional if you draw in FreeMind or Freeplane directly):
   ```
   python3 tools/mindmap.py import outline.txt -o software/Caching.mm
   ```
4. **Refine** the `.mm` in FreeMind or Freeplane if you like. The `.mm` file is the source of truth.
5. **Render** it:
   ```
   python3 tools/mindmap.py render software/Caching.mm
   ```
   This writes, next to the `.mm`:
   - `.svg`: a sharp vector image
   - `.png`: a 2x image for the README, rendered with headless Google Chrome (skip it with `--no-png`)
   - `.md`: the same content as a nested list, which GitHub can search and screen readers can read
6. **Add it to the README** gallery with a heading, the image and links to the `.md` outline and `.mm` source.
7. **Update the backlog**: move the item to *Done*.

The tool needs only Python 3, with no packages to install. Making the PNG also needs Google Chrome.

## Known gaps

- The older maps have no editable sources. They can only be changed by redrawing them.
- `software/mindmap.mm` is an empty placeholder file.
- Text in images can't be searched. New maps fix this with the `.md` outline. Older maps would need
  their outlines typed in.

These are tracked under *Housekeeping* in the [backlog](BACKLOG.md).

## Licence

GPL-3.0, see [LICENSE](../LICENSE). Notes by Manas Ranjan Dash ([@simplymanas](https://github.com/simplymanas)).
