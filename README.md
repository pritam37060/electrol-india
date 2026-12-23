# Electrol India

**[Open the live 2024 dashboard ↗](https://pritam37060.github.io/electrol-india/)**

Compare seats and vote shares, filter by region, and select a constituency to see every candidate’s result. Export the filtered results as CSV. No sign-in required.

Explore Indian election results by constituency, party and election year. The application combines candidate records, maps and comparison charts so readers can see where parties won seats and how votes were distributed.

[Data sources and coverage](docs/IMPLEMENTATION-INVENTORY.md) · [Election datasets](data/results/) · [Calculation checks](tools/check-result-math.mjs)

## 2024 analysis

How many candidates contested each seat? The Maharashtra Assembly averaged **14.4 candidates per seat**, compared with **15.4** in the Lok Sabha election. The median was **13 candidates** in both elections. Karur had the largest Lok Sabha field (54), while Majalgaon had the largest Assembly field in Maharashtra (34).

| Election | Seats | Candidate entries | Candidates per seat |
| --- | ---: | ---: | ---: |
| [Lok Sabha](data/results/lok-all-india-2024.json) | 543 | 8,360 | 15.4 |
| [Maharashtra Assembly](data/results/assembly-maharashtra-2024.json) | 288 | 4,136 | 14.4 |
| Total | 831 | 12,496 | |

Each entry represents a candidacy in one contest. A person appearing in multiple contests can count more than once. The count excludes 830 None of the Above (NOTA) entries. Surat was uncontested and remains in the seat count.

## How to check the figures

1. In each linked JSON file, count the records in `seats`.
2. Expand each seat’s `c` array. Exclude rows where the first field, lowercased, is `nota` or `none of the above`.
3. Divide the remaining row count by the seat count. Round only the final average.

The [result calculations](js/result-math.js) distinguish incomplete rosters from uncontested seats. [Data quality tools](tools/repair-data-quality.mjs) check identifiers used to connect representative records. The [import audit](data/import-audit.json) documents duplicate records omitted during import.

## Explore the implementation

| Area | Where to look |
| --- | --- |
| Charts, comparisons and maps | [HTML](index.html) and [data adapter](js/html-data.js) |
| PostgreSQL and Supabase | [Database definitions and migrations](supabase/) |
| Data processing and tests | [Tools](tools/) |
| Account features and server functions | [Netlify](netlify/) |

## Run locally

Use Node.js 22 or later. From the repository root, run `npm ci` and `npm start`. Open the local address printed by the server. On Windows, `Start-Website.cmd` also starts the preview.

Run `node tools/check-result-math.mjs` for calculation checks and `npm run build` to generate the site in `dist/`. See [package scripts](package.json) for additional checks.

Account services require separate configuration. See [.env.example](.env.example) for variable names. Keep credentials in an untracked local environment file. The Windows utility `tools/Finish-Connection.cmd` uploads data to a configured backend and is unnecessary for browsing results.

## Coverage and limitations

The 2024 figures above come from the repository’s result files. Historical boundaries, some local election rosters and candidate biographies are incomplete. Missing vote counts should remain unavailable. Check the [source inventory](docs/IMPLEMENTATION-INVENTORY.md) before comparing elections. The news examples and [separate social preview](experiments/social-posts-preview/) are outside this analysis.
