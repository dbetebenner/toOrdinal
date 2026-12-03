# toOrdinal Overview: the proposed outline

**Status: proposed, for the maintainer to approve or trim.** Once it is approved, the maintainer writes one letter
per page kept, and the pipeline composes each page from that letter and the [code map](codemap.md). A page is labelled
"AI-composed draft" until the maintainer approves it with `knowledge_approve()` (dataimago-design
`wiki/decisions/package-site-factory.md`, decision 8). This file only proposes which pages exist and what each
letter needs to say. It writes no page.

The package-site design allows seven Overview headings: Purpose, Concepts, How it works, Workflows, Assumptions,
History, Glossary. toOrdinal is two exported functions over about 250 lines of R, so this proposes four pages and folds or
drops the other three.

## The pages

| # | Page | Proposed | Why |
|---|---|---|---|
| 1 | Purpose | **keep** | Only the maintainer knows why the package exists and who it serves; the code cannot say. |
| 2 | Concepts | **fold into 3** | The concepts are few: cardinal and ordinal, an ordinal *number* (`21st`) and an ordinal *word* (`twenty-first`), a suffix rule per language. They read best beside the rules. |
| 3 | How it works | **keep** | The two functions, the per-language rules, Turkish ordinal words and dates, each with permalinks to the lines. |
| 4 | Workflows | **drop** | There is one call to make. The Documentation page (the vignette) already shows it. |
| 5 | Assumptions and limits | **keep** | What each rule assumes (one form per language, digits only, English-only dates, Turkish words below 1000, network calls on attach) and the behaviour the code map records. A reader deciding whether to use it in a report needs this page most. |
| 6 | History | **keep** | Since 2015: seven languages (eight with the German variant) and three named contributors, from NEWS and git; the maintainer's letter supplies why each language came. |
| 7 | Glossary | **drop** | Under ten terms, each defined where it is used in page 3. |

## What each letter needs to say

The code map supplies the mechanics. Each letter supplies what only the maintainer knows; a sentence or a paragraph per
question is enough.

**1. Purpose**
- Why did you write toOrdinal in 2015? What were you producing that needed ordinals (reports, tables, dates)?
- Who uses it now, as far as you know?
- What should it never try to be (for example, a full number-to-words library)?

**3. How it works** (with Concepts)
- Why suffix rules per language, rather than a lookup table or an external library?
- Is a rule meant to give one form per language (French `1re` is the feminine form; Spanish and German have others), or
  is the form a known simplification?
- Ordinal words exist for Turkish only. Is the plan to add them for other languages, or to keep them a Turkish feature?

**5. Assumptions and limits**
- The code map's "Observed" table lists what the code does that a reader may not expect: Spanish `.er` for 11 and 13,
  the feminine French `1re`, German `ste` from 20, dates only in English. Which are deliberate, and which should the
  page simply state as limits? (The three bugs it first listed were fixed in #13.)
- The startup message makes two network calls when the package is attached interactively. Should the page say so?

**6. History**
- How did each language arrive (Swedish from Jeff Erickson, Dutch from @huisman, Turkish in 2024), and what prompted
  them?
- Anything about the package's life on CRAN worth telling (CRAN changes, uses you heard of)?

## To approve

Keep, drop or merge any row above and say so in the PR. If a dropped heading should stay, it gets a letter like the
others. Merging this file records the approved outline; the letters and pages follow in their own PRs.
