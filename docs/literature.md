# Literature discovery notes

The [README research and citation section](../README.md#research-and-citation)
is the canonical, community-maintained bibliography. It lists papers directly,
with DOI links, and distinguishes confirmed use, citation-index records,
and unverified leads. The list does not claim to include every citation.

## Search method

Search date: 2026-12-24. OpenAlex queries:

- [Package DOI, 2 indexed citing works](https://api.openalex.org/works?filter=cites:W4399504560)
- [2014 software paper, 7 indexed citing works](https://api.openalex.org/works?filter=cites:W2324958957)
- [2015 practical paper, 12 indexed citing works](https://api.openalex.org/works?filter=cites:W2473791957)
- [Package-name full-text search, 29 results](https://api.openalex.org/works?filter=fulltext.search:cacIRT)

Deduplicated by OpenAlex work ID; removed the package record, the two
primary software papers, and an apparently unrelated 1979 record. This yielded
27 additional candidate or indexed works, including
the 3 directly verified applications. The nonparametric paper is also
listed once in the primary-publications section because it directly cites
the package; it is included in the count above. Metadata years may represent
online-first rather than print dates; verify before formal citation.
Citation-index coverage is incomplete for software and grey literature.

Complement this with exact-name and variant searches on scholarly indexes;
check references or methods sections for software use; deduplicate by DOI,
title and author/year; record stable links and evidence. Do not infer findings,
endorsement, or package use from a title alone. Repeat periodically, and
invite authors to submit published uses or reproducible examples.
