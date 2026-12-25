# Literature discovery notes

The [README research and citation section](../README.md#research-and-citation)
is the canonical, community-maintained bibliography. It lists papers directly,
with DOI or repository links, and distinguishes confirmed use, citation-index
records, verified mentions, and unverified leads. The list does not claim to
include every citation.

## Search method

Search date: 2026-12-24. OpenAlex queries:

- [Package DOI, 2 indexed citing works](https://api.openalex.org/works?filter=cites:W4399504560)
- [2014 software paper, 7 indexed citing works](https://api.openalex.org/works?filter=cites:W2324958957)
- [2015 practical paper, 12 indexed citing works](https://api.openalex.org/works?filter=cites:W2473791957)
- [Package-name full-text search, 29 results](https://api.openalex.org/works?filter=fulltext.search:cacIRT)

Deduplicated by OpenAlex work ID; removed the package record, the two
primary software papers, and an apparently unrelated 1979 record. This yielded
27 additional candidate or indexed works, including
the 3 directly verified applications at the time of the initial search. The
nonparametric paper is also listed once in the primary-publications section because it directly cites
the package; it is included in the count above. Metadata years may represent
online-first rather than print dates; verify before formal citation.
Citation-index coverage is incomplete for software and grey literature.

Complement this with exact-name and variant searches on scholarly indexes;
check references or methods sections for software use; deduplicate by DOI,
title and author/year; record stable links and evidence. Do not infer findings,
endorsement, or package use from a title alone. Repeat periodically, and
invite authors to submit published uses or reproducible examples.

## Full-text verification update (2026-12-25)

Scope: the seven full-text leads from the original search, including Béland
and Falk (2022). Evidence from authors' methods, abstracts, or code was
required to classify actual package use. A name in a list of software is
a verified mention, not evidence of use or a formal citation.

| Work (OpenAlex ID) | Status | Evidence and location |
|---|---|---|
| Suaklay (2016), [W4386373287](https://openalex.org/W4386373287) | Confirmed use | [Chulalongkorn University thesis](https://digiverse.chula.ac.th/Info/item/dc:16509), DOI 10.58837/chula.the.2016.202, full PDF p. 111 (printed p. 94), item 4.3: cacIRT is used for Rudner and Lee indices; Guo's method is separately coded by the author. The bibliography (printed p. 207) cites cacIRT 1.4, and Appendix B (e.g., printed pp. 220, 225, 231) loads `library(cacIRT)`. |
| Çelikten & Çakan (2019), [W2956012335](https://openalex.org/W2956012335) | Confirmed use | [Publisher PDF](https://dergipark.org.tr/tr/download/article-file/748222#page=11), printed p. 115, data analysis: Rudner-based individual CA and CC computed with cacIRT from ability estimates, standard errors, and cut scores. The article used `mirt` to estimate abilities. |
| Çelikten Demirel (2021), [W7241472118](https://openalex.org/W7241472118) | Confirmed use | Gazi University doctoral thesis, pp. 66–67, section *Sınıflama İndekslerinin Elde Edilmesi*: cacIRT is identified for estimating conditional and marginal CA and CC according to Rudner. Reviewed the university-hosted PDF (AVESİS file ID 680b274f-1f30-44b1-9005-9acea1a3384f, PDF page 84 onward); its signed download URL expires. [Thesis catalog, no. 677928](https://tezara.org/theses/677928); [Gazi University thesis listing](https://gef-egitimbilimleri-olcmedegerlendirme.gazi.edu.tr/view/page/295768/mezunlarimiz). |
| Béland & Falk (2022), [W4223957752](https://openalex.org/W4223957752) | Confirmed use | [Full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC9118929/), Study 1 Method and Study 2 Method: cacIRT generated item responses under the 2PLM; Study 2 identifies the `sim()` function. The reference list specifies package version 1.4. |
| Yakut (2022), [W7241683519](https://openalex.org/W7241683519) | Confirmed use | [Gazi University thesis abstract](https://avesis.gazi.edu.tr/yonetilen-tez/d55b9d11-9a26-4f43-ac6c-bb2b66142788/madde-tepki-kurami-kapsaminda-siniflama-dogrulugu-indekslerinin-karsilastirilmasi): cacIRT calculated CA, CC and corresponding bias; `irtoys` generated data. The [2025 article](https://doi.org/10.5281/zenodo.15075438) identifies this master's thesis as its basis ([article PDF, p. 90](https://dergipark.org.tr/en/download/issue-file/86473#page=96)). |
| Han (2022), [W4225257009](https://openalex.org/W4225257009) | Confirmed use | [Publisher full text](https://www.mdpi.com/2227-7390/10/9/1493), Section 3 (Method): cacIRT generated response vectors from simulated item parameters and abilities; `ROCR` calculated AUC and constructed ROC curves. |
| Paes et al. (2025), [W4411842804](https://openalex.org/W4411842804) | Verified mention only | [Publisher full text](https://www.scirp.net/journal/paperinformation?paperid=143673), Section 4.2: cacIRT appears in a list of available R IRT packages, whereas `mirt` is explicitly identified as used. No cacIRT application is claimed. |

Outcome: 6 newly confirmed software-use records and 1 verified mention.
The original 27-work discovery set now comprises 9 confirmed software-use
records, 16 separately listed citation-index records, 1 verified mention,
and 1 nonparametric paper listed under primary publications. The 16 indexed
citation records were not re-audited in this update. No full-text search
leads from the original search remain pending. The count is of publications,
not independent studies; Yakut (2022) and Yakut & Önen (2025) are related.
