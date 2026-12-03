# toOrdinal code map

The code map the Overview pages are composed from, with the maintainer's letters (dataimago-design
`wi-20261101-package-site-knowledge-pipeline`; the founder's "outline-first", 2026-11-17). Written by hand from
the source, because the pipeline's own code-map step does not exist yet; its format may change when it does.

- **Snapshot:** `dbetebenner/toOrdinal` at
  [`70fbc7c`](https://github.com/dbetebenner/toOrdinal/tree/70fbc7c68121e072890bc05e5a5659e729be6ded), version
  `1.3-9.1` (DESCRIPTION, dated 2024-12-3). Every link below is pinned to that commit.
- **Behaviour** listed under "Observed" was run against these sources on 2026-12-03 (`Rscript`, sourcing `R/` without
  attaching the package). Nothing here was changed.

## The package

| | |
|---|---|
| Title | Cardinal to Ordinal Number & Date Conversion |
| R | `>= 3.3` |
| Imports | `crayon` (the startup message's colours), `pkgsearch` (the startup message's CRAN version) |
| Suggests | `knitr`, `rmarkdown`, `testthat` |
| Exports | `toOrdinal`, `toOrdinalDate` ([NAMESPACE](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/NAMESPACE)) |
| Authors | Damian W. Betebenner (aut, cre); Andrew Martin and Jeff Erickson (ctb) |
| Home | CRAN; `CenterForAssessment/toOrdinal` upstream; this fork carries the dataimago site under `ui/www/` |

## Public functions

| Function | Where | What it does |
|---|---|---|
| `toOrdinal(cardinal_number, language = "English", convert_to = "ordinal_number")` | [R/toOrdinal.R#L1-L8](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal.R#L1-L8) | Vectorised: `sapply` over `toOrdinal_INTERNAL`, one element at a time, names dropped. |
| `toOrdinalDate(date = NULL, language = "English")` | [R/toOrdinalDate.R#L1-L8](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinalDate.R#L1-L8) | Vectorised the same way over `toOrdinalDate_INTERNAL`. |

## How a number becomes an ordinal

All in `R/toOrdinal_Utility_Functions.R`.

1. **Checks** ([L8-L16](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L8-L16)): a non-integer or negative number stops with
   "must be a non-negative integer"; a language outside the supported list stops and names the list. `language` and
   `convert_to` are case-insensitive; `convert_to` accepts `_` or a space.
2. **`convert_to = "ordinal_number"`** ([L18-L58](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L18-L58)): a `switch` on the
   language picks a suffix, and the result is the digits plus the suffix.

   | Language | Rule in the code | Lines |
   |---|---|---|
   | Dutch | `de` for 11 to 19 (last two digits); `ste` if the last digit is 1, 8 or 0; else `de` | [L23-L31](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L23-L31) |
   | English | `th` for a last two digits of 11, 12, 13; else by the last digit: 1 `st`, 2 `nd`, 3 `rd`, other `th` | [L32-L38](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L32-L38) |
   | French | `re` for 1; else `e` | [L39](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L39) |
   | German | `te` up to 19; `ste` from 20 | [L40](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L40) |
   | German (alt) | `.` | [L41](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L41) |
   | Spanish | `.er` if the last digit is 1 or 3; else `..º` | [L42-L45](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L42-L45) |
   | Swedish | `:e` for a last two digits of 11, 12, or a last digit of 0, 3 to 9; else `:a` | [L46-L50](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L46-L50) |
   | Turkish | `.` | [L51-L53](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L51-L53) |

   The last digits are read as text with `strTail` ([L112-L137](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L112-L137)),
   except Dutch, which uses `%%`.
3. **`convert_to = "ordinal_word"`** ([L60-L91](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L60-L91)): Turkish only. Every
   other language stops with "Language logic not implemented." Turkish builds the cardinal word from a table of 1 to
   9, the tens and the hundreds (`get_turkish_number_word`,
   [L140-L164](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L140-L164)), then adds a suffix chosen by the word's last vowel
   (vowel harmony: `ıncı`, `uncu`, `inci`, `üncü`; `turkish_ordinal_suffix`,
   [L167-L185](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L167-L185)). Numbers from 1000 stop.

## How a date becomes an ordinal date

`toOrdinalDate_INTERNAL` ([L95-L109](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/toOrdinal_Utility_Functions.R#L95-L109)): English only. It formats the
date as month name, the ordinal day (through `toOrdinal`), a comma and the year: `"2017-10-09"` gives
`"October 9th, 2017"`. With no date it is meant to use `Sys.time()`. Any other language falls through and returns
`NULL`.

## When the package is attached

[R/zzz.R#L5-L48](https://github.com/dbetebenner/toOrdinal/blob/70fbc7c68121e072890bc05e5a5659e729be6ded/R/zzz.R#L5-L48:) in an interactive session only, a startup message with the installed version,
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
| English dates | `"2017-10-09"` |

Not covered: French, German (alt), Spanish, Turkish (both modes), `ordinal_word`, `toOrdinalDate()` with no date,
dates in other languages, and the startup message.

## Observed (2026-12-03, against the sources at `70fbc7c`)

These are what the code does today, including where it differs from the vignette or from the language. They are
facts for the maintainer's letters (Assumptions and limits), not changes; any fix belongs upstream.

| Call | Result |
|---|---|
| `toOrdinal(c(1, 2, 3, 21, 100, 101), "spanish")` | `1.er 2..º 3.er 21.er 100..º 101.er` (a doubled full stop before `º`) |
| `toOrdinal(c(19, 20, 100, 101), "german")` | `19te 20ste 100ste 101ste` |
| `toOrdinal(1, "french")` | `1re` (the feminine form) |
| `toOrdinal(n, "turkish", "ordinal_word")` for 1, 10, 40, 100, 101 | `birinci onuncu kırkıncı yüzüncü yüz birinci` |
| the same for 6, 150 | `altııncı`, `yüz elliinci` (the word's final vowel is kept before the suffix's) |
| the same for 11, 99, 999 | error: infinite recursion (any number whose last two digits are 11 to 99 and not a multiple of ten, such as 11, 21, 111) |
| the same for 0 | error: argument is of length zero |
| `toOrdinal(NA)`, `toOrdinal("12")` | R errors, not the package's own message |
| `toOrdinalDate()` | an empty list (the vignette says it uses the current date) |
| `toOrdinalDate("2017-10-09", "german")` | a list holding `NULL` |

## Documentation and history

- **Vignette** `inst/doc/toOrdinal.Rmd`: Introduction, Use, Examples, Contributions & Requests. It lists English,
  French, German, Spanish and Swedish in the introduction and adds Dutch under Use; it does not mention Turkish, German
  (alt) or ordinal words beyond "a possibility".
- **NEWS.md**: 0.0-1 (released) to 1.3-0.0. Swedish in 0.0-3 (Jeff Erickson), ordinal words and language messages in
  0.0-2, German (alt) and German zero in 0.0-7, `toOrdinalDate` in 1.1-0.0, Dutch in 1.2-0.0. Turkish is not in NEWS;
  git dates it to 2024-11-26 ("Updating logic and adding Turkish").
- **Git:** 170 commits, the first on 2015-03-05.
- **Site:** the Overview is a placeholder (`ui/www/overview/index.qmd`) until these pages exist.
