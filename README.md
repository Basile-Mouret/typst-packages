# typst-packages

[![Templates](https://github.com/Basile-Mouret/typst-packages/actions/workflows/templates.yml/badge.svg)](https://github.com/Basile-Mouret/typst-packages/actions/workflows/templates.yml)

My personal [Typst](https://typst.app) templates, ready to use with `typst init`.

| Package | Kind | Purpose |
|---|---|---|
| `@local/notes:0.1.0` | package | Lecture notes (single `.typ` file, layout + theorems) |
| `@local/report:0.1.0` | template | Reports (cover page, chapters, bibliography) |
| `@local/theorems:0.1.0` | package | Colored theorem environments (ctheorems), shared by both templates |

## Previews

Compiled automatically by GitHub Actions on every push to `main`.

| Notes | Report |
|:---:|:---:|
| [![notes](https://github.com/Basile-Mouret/typst-packages/raw/previews/notes-p1.png)](https://github.com/Basile-Mouret/typst-packages/blob/previews/notes.pdf) | [![report p1](https://github.com/Basile-Mouret/typst-packages/raw/previews/report-p1.png)](https://github.com/Basile-Mouret/typst-packages/blob/previews/report.pdf) |

Click a preview to open the full PDF.

## Installation

```bash
git clone git@github.com:Basile-Mouret/typst-packages.git ~/.typst-packages
```

Then add this to `~/.zshrc` (or `~/.bashrc`):

```bash
export TYPST_PACKAGE_PATH="$HOME/.typst-packages"
```

## Layout

```
.typst-packages/
├── .github/workflows/templates.yml   # CI: compiles every template
└── local/
    ├── notes/0.1.0/
    │   ├── typst.toml                # package manifest
    │   ├── lib.typ                   # notes_template, imports @local/theorems
    │   └── template/main.typ         # example, used for the CI preview
    ├── report/0.1.0/
    │   ├── typst.toml
    │   └── template/
    │       ├── report.typ
    │       ├── chapters/
    │       ├── bibliography.bib
    │       ├── Makefile
    │       └── packages/theorems  →  ../../../../theorems/0.1.0   (symlink)
    └── theorems/0.1.0/
        ├── typst.toml
        └── config.typ                # ← single source for the theorems
```

## Templates

### Lecture notes

`notes` is a package, not a project folder: a course is a single `.typ` file, anywhere on disk.

```typst
#import "@local/notes:0.1.0": *

#show: notes_template(
  course: "Analysis",
  title: "Chapter 1 — Sequences",
  date: "November 28, 2026",
  professor: "Prof. Smith",
  lang: "fr",          // default: "en"
)

= Sequences
#definition[...]
```

That one import is enough: all theorem environments (`theorem`, `definition`, `proof`…) are available and styled, and headings are numbered "I.1". The title block sits at the top of the first page, a header (course · title) starts on page 2, and pages are numbered "1 / N".

Such a file only compiles on a machine where this repo is installed, so share the **PDF**. `typst init @local/notes:0.1.0 my-course` still works and creates a folder with just an example `main.typ`.

### Report

```bash
typst init @local/report:0.1.0 my-report
cd my-report
make         # build the PDF
make clean   # remove generated files
```

Content is split across `chapters/` (cover, abstract and table of contents, introduction, content, conclusion). References go in `bibliography.bib`.

## Theorems

Built on [`ctheorems`](https://typst.app/universe/package/ctheorems), which is downloaded automatically from Typst Universe.

| Environment | Style | Numbering |
|---|---|---|
| `theorem` | blue box | 1.1, 1.2… (per section) |
| `proposition` | teal box | same, own counter |
| `lemma` | slate-blue box | same, own counter |
| `corollary` | blue bar | follows its theorem (1.1.1) |
| `definition` | green box | 1.1, 1.2… |
| `example` | orange bar | 1.1, 1.2… |
| `remark` | grey bar, italic | 1.1, 1.2… |
| `attention` | red box | unnumbered |
| `proof` | italic, ends with □ | — |

```typst
#definition("Finite set")[A set is finite if…]
#theorem[Every subset of a finite set is finite.] <thm-finite>
#proof[By induction.]
#corollary[A consequence of @thm-finite.]
#attention[Don't confuse finite and countable.]
```

- **Change a color**: edit the matching `c-…` variable at the top of `local/theorems/0.1.0/config.typ`. The background, bar and title all follow.
- **Make a block unnumbered**: `.with(numbering: none)`.
- **Import directly** (quick document, no template): `#import "@local/theorems:0.1.0": *`. That document will only compile on a machine where this repo is installed.

### symlink

`config.typ` exists only once, in `local/theorems/0.1.0/`. Each template reaches it through a relative symlink:

- Git stores the link as a link, so the repo stays consistent after a clone.
- `typst init` **follows** the link and copies the real content, so every new project is self-contained and compiles anywhere, even without this repo.
- Existing projects keep their own copy, so editing the theorems never changes how old documents look.

To hook up a new template:

```bash
ln -s ../../../../theorems/0.1.0 local/<template>/<version>/template/packages/theorems
```
## Adding a template

1. Create `local/<name>/<version>/` with a `lib.typ` (a single comment is enough) and a `typst.toml`:

   ```toml
   [package]
   name = "<name>"
   version = "<version>"
   entrypoint = "lib.typ"

   [template]
   path = "template"
   entrypoint = "main.typ"
   ```

2. Put the project files in `template/`. That folder, and only that folder, is what `typst init` copies.
3. Use **relative** imports (no `@local/...`) inside the template, so generated projects stay shareable.

## CI

On every push, GitHub Actions (`.github/workflows/templates.yml`):

1. finds every package with a `[template]` section;
2. runs `typst init` on each one;
3. compiles with `make && make clean` if the project has a Makefile, `typst compile` otherwise;
4. renders pages 1–2 as PNG and uploads the PDFs and PNGs as artifacts;
5. on `main`, force-pushes them to the `previews` branch, which the previews above point to.
