# toOrdinal code map

The code map the Overview pages are composed from, with the maintainer's letters (dataimago-design
`wi-20261101-package-site-knowledge-pipeline`; the founder's "outline-first", 2026-11-17). Written by hand from
the source, because the pipeline's own code-map step does not exist yet; its format may change when it does.

- **Snapshot:** `dbetebenner/toOrdinal` at
  [`0c4fa4c`](https://github.com/dbetebenner/toOrdinal/tree/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c), version
  `1.3-9.1` (DESCRIPTION, dated 2024-12-3), after the fixes of #13. Every link below is pinned to that commit.
- **Behaviour** listed under "Observed" was run against these sources on 2026-12-03 (`Rscript`, sourcing `R/` without
  attaching the package). Nothing here was changed.

## The package

| | |
|---|---|
| Title | Cardinal to Ordinal Number & Date Conversion |
| R | `>= 3.3` |
| Imports | `crayon` (the startup message's colours), `pkgsearch` (the startup message's CRAN version) |
| Suggests | `knitr`, `rmarkdown`, `testthat` |
| Exports | `toOrdinal`, `toOrdinalDate` ([NAMESPACE](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/NAMESPACE)) |
| Authors | Damian W. Betebenner (aut, cre); Andrew Martin and Jeff Erickson (ctb) |
| Home | CRAN; `CenterForAssessment/toOrdinal` upstream; this fork carries the dataimago site under `ui/www/` |

## Public functions

| Function | Where | What it does |
|---|---|---|
| `toOrdinal(cardinal_number, language = "English", convert_to = "ordinal_number")` | [R/toOrdinal.R#L1-L8](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal.R#L1-L8) | Vectorised: `sapply` over `toOrdinal_INTERNAL`, one element at a time, names dropped. |
| `toOrdinalDate(date = NULL, language = "English")` | [R/toOrdinalDate.R#L1-L11](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinalDate.R#L1-L11) | Vectorised the same way over `toOrdinalDate_INTERNAL`; with no date it uses today's. |

## How a number becomes an ordinal

All in `R/toOrdinal_Utility_Functions.R`.

1. **Checks** ([L8-L16](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L8-L16)): a non-integer or negative number stops with
   "must be a non-negative integer"; a language outside the supported list stops and names the list. `language` and
   `convert_to` are case-insensitive; `convert_to` accepts `_` or a space.
2. **`convert_to = "ordinal_number"`** ([L18-L58](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L18-L58)): a `switch` on the
   language picks a suffix, and the result is the digits plus the suffix.

   | Language | Rule in the code | Lines |
   |---|---|---|
   | Dutch | `de` for 11 to 19 (last two digits); `ste` if the last digit is 1, 8 or 0; else `de` | [L23-L31](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L23-L31) |
   | English | `th` for a last two digits of 11, 12, 13; else by the last digit: 1 `st`, 2 `nd`, 3 `rd`, other `th` | [L32-L38](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L32-L38) |
   | French | `re` for 1; else `e` | [L39](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L39) |
   | German | `te` up to 19; `ste` from 20 | [L40](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L40) |
   | German (alt) | `.` | [L41](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L41) |
   | Spanish | `.er` if the last digit is 1 or 3; else `.º` | [L42-L45](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L42-L45) |
   | Swedish | `:e` for a last two digits of 11, 12, or a last digit of 0, 3 to 9; else `:a` | [L46-L50](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L46-L50) |
   | Turkish | `.` | [L51-L53](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L51-L53) |

   The last digits are read as text with `strTail` ([L111-L136](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L111-L136)),
   except Dutch, which uses `%%`.
3. **`convert_to = "ordinal_word"`** ([L60-L90](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L60-L90)): Turkish only. Every
   other language stops with "Language logic not implemented." Turkish builds the cardinal word from a table of 1 to
   9, the tens and the hundreds, joining the hundreds or tens word with the word for the rest (`get_turkish_number_word`,
   [L138-L160](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L138-L160)). It then adds a suffix chosen by the word's last vowel
   (vowel harmony: `ıncı`, `uncu`, `inci`, `üncü`), without the suffix's first vowel after a word ending in a vowel
   (`ikinci`), and softens `dört` to `dörd` (`dördüncü`) (`turkish_ordinal_word`,
   [L162-L187](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L162-L187)). Below 1 and from 1000 it stops.

## How a date becomes an ordinal date

`toOrdinalDate_INTERNAL` ([L94-L108](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinal_Utility_Functions.R#L94-L108)): English only. It formats the
date as month name, the ordinal day (through `toOrdinal`), a comma and the year: `"2017-10-09"` gives
`"October 9th, 2017"`. With no date, `toOrdinalDate` supplies today's
([R/toOrdinalDate.R#L6-L7](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/toOrdinalDate.R#L6-L7)). Any other language falls through and returns `NULL`.

## When the package is attached

[R/zzz.R#L5-L48](https://github.com/dbetebenner/toOrdinal/blob/0c4fa4cabe3f6e676ef5be08f3df5c84876cd90c/R/zzz.R#L5-L48): in an interactive session only, a startup message with the installed version,
the CRAN version (`pkgsearch::cran_package`, a network call) and the development version (it reads `DESCRIPTION`
from `CenterForAssessment/toOrdinal` on GitHub, a second network call), each falling back to "Not Available". It shows
`toOrdinalDate("2024-12-4")`, a help tip and the documentation URL. `.onLoad` is empty.

## Tests

`tests/testthat/`, one file per language:

| Covered | Cases |
|---|---|
| English | 0 to 40; a negative number errors |
| Dutch | 0 to 30; a negative number errors |
| German | 0 to 20; a negative number errors |
| Swedish | 0 to 40, and 101, 102, 111, 112; a negative number errors |
| Spanish | 1 to 10, 20, 22 |
| Turkish | ordinal numbers; ordinal words for 28 numbers from 1 to 999; the errors for 0 and 1000 |
| English dates | `"2017-10-09"`; no date gives today's |

Not covered: French, German (alt), dates in other languages, and the startup message.

## Observed (2026-12-03, against the sources at `0c4fa4c`)

What the code does today, where it may differ from the language or the reader's expectation. They are facts for the
maintainer's letters (Assumptions and limits), not changes.

| Call | Result |
|---|---|
| `toOrdinal(c(1, 2, 3, 11, 13, 21), "spanish")` | `1.er 2.º 3.er 11.er 13.er 21.er` (`.er` follows the last digit, so 11 and 13 get it too) |
| `toOrdinal(c(19, 20, 100, 101), "german")` | `19te 20ste 100ste 101ste` |
| `toOrdinal(1, "french")` | `1re` (the feminine form) |
| `toOrdinal(NA)`, `toOrdinal("12")` | R errors, not the package's own message |
| `toOrdinalDate("2017-10-09", "german")` | a list holding `NULL` |

Fixed in #13 (`0c4fa4c`), each with a test: Turkish ordinal words looped forever from 11 on and doubled a final vowel
(`altııncı`); Spanish gave `2..º`; `toOrdinalDate()` with no date returned an empty list.

## Documentation and history

- **Vignette** `inst/doc/toOrdinal.Rmd`: Introduction, Use, Examples, Contributions & Requests. It lists English,
  French, German, Spanish and Swedish in the introduction and adds Dutch under Use; it does not mention Turkish, German
  (alt) or ordinal words beyond "a possibility".
- **NEWS.md**: 0.0-1 (released) to 1.3-0.0. Swedish in 0.0-3 (Jeff Erickson), ordinal words and language messages in
  0.0-2, German (alt) and German zero in 0.0-7, `toOrdinalDate` in 1.1-0.0, Dutch in 1.2-0.0. Turkish is not in NEWS;
  git dates it to 2024-11-26 ("Updating logic and adding Turkish").
- **Git:** 170 commits, the first on 2015-03-05.
- **Site:** the Overview is a placeholder (`ui/www/overview/index.qmd`) until these pages exist.
