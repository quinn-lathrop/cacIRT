# cacIRT

**Classification Accuracy and Consistency under Item Response Theory**

[![CRAN version](https://www.r-pkg.org/badges/version/cacIRT)](https://CRAN.R-project.org/package=cacIRT)
[![R-CMD-check](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml)
[![DOI](https://img.shields.io/badge/DOI-10.32614%2FCRAN.package.cacIRT-blue)](https://doi.org/10.32614/CRAN.package.cacIRT)

`cacIRT` estimates the accuracy and consistency of classifications based on test
scores or underlying ability estimates, with methods for dichotomous and
polytomous item responses. Classification accuracy (CA) concerns agreement
with a true classification; classification consistency (CC) concerns
agreement across independent equivalent assessments. The choice of method,
cut-score scale, item model, and marginalization matters.

## Installation

Install the published CRAN version:

```r
install.packages("cacIRT")
```

The repository contains development work. Check [NEWS](NEWS.md) for changes.
Version 1.5 corrects two issues affecting some analyses in version 1.4. It is
not a CRAN release until accepted and listed on CRAN.

## Quick start

Compare two approaches using hypothetical 2PL item parameters (columns are
discrimination, difficulty and guessing). For a 1PL or 2PL model, keep
the guessing column and set it to zero. Set `D` to the logistic scaling
constant used during item calibration.

```r
library(cacIRT)

ip <- cbind(
  discrimination = rep(1, 20),
  difficulty = seq(-2, 2, length.out = 20),
  guessing = rep(0, 20)
)
q <- normal.qu(41)

# Lee's method: cut score on the total-score scale.
lee <- class.Lee(12, ip, quadrature = q, D = 1)
lee$Marginal
head(lee$Conditional$Accuracy)

# Rudner's method: cut score on the latent ability (theta) scale.
rud <- class.Rud(0, ip, quadrature = q, D = 1)
rud$Marginal
```

These are not interchangeable cut scores or estimands. To obtain the
expected total score at a latent cut point, sum the item probabilities:
`sum(irf(ip, 0, D = 1)$f)`. Use the method consistent with how the
actual classification decision is made. Read the
[practical guide](https://files.eric.ed.gov/fulltext/EJ1076011.pdf) for
discussion of design and interpretation.

## Which function should I use?

| Method | Cut-score scale | Main functions |
|---|---|---|
| Lee, dichotomous IRT | Total score | `class.Lee()`, `Lee.P()`, `Lee.D()` |
| Rudner | Latent ability | `class.Rud()`, `Rud.P()`, `Rud.D()` |
| Lee, polytomous IRT | Total score | `Lee.poly.P()`, `Lee.poly.D()`, `gen.rec.raw()` |
| Nonparametric | Total score | `pnr()`, `Lee.pnr()` |
| Supporting IRT functions | Varies | `irf()`, `iif()`, `tif()`, `SEM()`, `MLE()`, `normal.qu()`, `sim()`, `recursive.raw()` |

The **P** method computes sample-based marginal indices; the **D** method
uses quadrature points and weights to average over a distribution. The
argument `D` in IRT functions is a separate logistic scaling constant,
not a choice of marginalization method. Most classification functions
also return conditional estimates and support multiple cut scores.
See `help(package = "cacIRT")` and individual function help for details.

## Contributing and maintenance

I developed cacIRT during my graduate studies and am delighted that it
continues to be useful to researchers and practitioners. This is an
open-source research project maintained in my spare time, not a full-time
job or a commercially supported product. I will review contributions as
time permits, but cannot promise a particular response time, feature
roadmap, or regular release schedule.

**Community contributions are very welcome.** In particular:

- Report bugs through the [issue tracker](https://github.com/quinn-lathrop/cacIRT/issues).
  A minimal reproducible example using synthetic data, your R/package
  versions, and the expected result is especially helpful.
- Submit focused pull requests for bug fixes, tests, and documentation.
  Numerical changes should include a regression test and an explanation
  of the mathematical or empirical basis.
- Share reproducible examples, applications, or papers that cite or use
  cacIRT. Please open an issue or pull request to add them to the bibliography.
- If you are interested in helping maintain cacIRT more substantially,
  I would be happy to discuss a longer-term contributor or maintainer role.

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for coding standards,
backward-compatibility expectations, and testing instructions. The goal
is to maintain a trustworthy, reproducible research tool with as little
unnecessary maintenance overhead as possible.

## Research and citation

Use `citation("cacIRT")` to cite the installed package version and its
software article. The literature below is a living bibliography of
identified papers, theses and other scholarly works that use or reference
the package or its primary software publications. Links lead to the
publisher, DOI, repository, or public index record, rather than copied PDFs.

Coverage is not exhaustive: citation indexes miss software references.
The categories distinguish explicit evidence of software use from indirect
citations and full-text leads. If your work is missing, please submit it.

### Primary publications and methodological context

- Lathrop, Q. N. (2014). [R Package cacIRT: Estimation of Classification Accuracy and Consistency Under Item Response Theory](https://doi.org/10.1177/0146621614536465). *Applied Psychological Measurement*, 38(7), 581–582.
- Lathrop, Q. N. (2015). [Practical Issues in Estimating Classification Accuracy and Consistency with R Package cacIRT](https://doi.org/10.7275/43vm-p442). *Practical Assessment, Research & Evaluation*, 20(18). [Open PDF via ERIC](https://files.eric.ed.gov/fulltext/EJ1076011.pdf).
- Lathrop, Q. N., & Cheng, Y. (2014). [A Nonparametric Approach to Estimate Classification Accuracy and Consistency](https://doi.org/10.1111/jedm.12048). *Journal of Educational Measurement*, 51(3), 318–334. (Also indexed as a citation to the package DOI.)
- Lathrop, Q. N., & Cheng, Y. (2013). [Two Approaches to Estimation of Classification Accuracy Rate Under Item Response Theory](https://doi.org/10.1177/0146621612471888). *Applied Psychological Measurement*, 37(3), 226–241.
- Lee, W. (2010). [Classification consistency and accuracy for complex assessments using item response theory](https://doi.org/10.1111/j.1745-3984.2009.00096.x). *Journal of Educational Measurement*, 47, 1–17.
- Lee, W., Hanson, B. A., & Brennan, R. L. (2002). [Estimating consistency and accuracy indices for multiple classifications](https://doi.org/10.1177/014662102237797). *Applied Psychological Measurement*, 26, 412–432.
- Rudner, L. M. (2001). [Computing the expected proportions of misclassified examinees](https://openpublishing.library.umass.edu/pare/article/1389/galley/1340/download/). *Practical Assessment, Research & Evaluation*, 7(14), 1–5.
- Rudner, L. M. (2005). [Expected classification accuracy](https://openpublishing.library.umass.edu/pare/article/1646/galley/1597/download/). *Practical Assessment, Research & Evaluation*, 10(13), 1–4.

Also see the [NCME software database entry](https://ncme.org/resources/professional-learning/software-database/cacirt/)
and the [archived CRAN package metadata](https://CRAN.R-project.org/package=cacIRT).

### Confirmed package use

The public article text or abstract explicitly identifies the software:
- Oscar González et al. (2022). [How Accurate and Consistent Are Score-Based Assessment Decisions? A Procedure Using the Linear Factor Model](https://doi.org/10.1177/10731911221113568). Used cacIRT with population item parameters as a comparison in a simulation. [Evidence](https://pmc.ncbi.nlm.nih.gov/articles/PMC10807789/).
- Elif Kaya et al. (2022). [IRT-based classification analysis of an English language reading proficiency subtest](https://doi.org/10.1177/02655322211068847). Used the package to calculate classification accuracy and consistency in the reading subtest analysis. [Evidence](https://research-repository.st-andrews.ac.uk/bitstream/handle/10023/27255/Kaya_2022_LT_IRT_based_classification_AAM.pdf?sequence=1).
- Nurşah Yakut & Emine Önen (2025). [Comparison of Classification Accuracy and Consistency Indices Under the Item Response Theory](https://doi.org/10.5281/zenodo.15075438). The abstract explicitly identifies cacIRT as a tool used for its simulated classification-index comparisons. [Evidence](https://dergipark.org.tr/en/pub/ijesp/article/1665304).

### Indexed citations to cacIRT or its software papers

The following works have a citation relationship to the package DOI or one
of its two primary software publications in OpenAlex as of 2026-12-24.
Except for the separately confirmed papers above, the specific use of
the R package has not been independently confirmed.

- Katie L. Kunze (2013). [The Accuracy of Accuracy Estimates for Single Form Dichotomous Classification Exams](http://hdl.handle.net/2286/R.I.17936). *Package DOI citation.*
- Susanne Alger (2016). [Is This Reliable Enough? Examining Classification Consistency and Accuracy in a Criterion-Referenced Test](https://doi.org/10.21449/ijate.245198). *2015 practical article citation.*
- Enis Dogan (2018). [An Application of the Partial Credit IRT Model in Identifying Benchmarks for Polytomous Rating Scale Instruments](https://doi.org/10.7275/1cf3-aq56). *2015 practical article citation.*
- Lok Heng Chau (2018). [Evaluating the correctness of IRT-based methods in computing classification consistency and accuracy indices in the presence of model misspecification](https://doi.org/10.14288/1.0371604). *2014 software article citation.*
- Lissette A. Tolentino et al. (2019). [Examining Alignment of Classification Quality to High-Stakes Test Decisions in Florida](https://doi.org/10.62798/pfev6300). *2014 software article citation, 2015 practical article citation.*
- Shumin Jing et al. (2021). [Estimating psychometric properties of computerized multistage testing](https://doi.org/10.17077/etd.005938). *2015 practical article citation.*
- Ayşenur Erdemir (2021). [TOPLAM PUAN VE ALT PUANLARIN BİRLİKTE KESTİRİLDİĞİ MODELLERİN KESTİRİM DOĞRULUĞU, GÜVENİRLİK VE SINIFLAMA DOĞRULUĞUNA GÖRE KARŞILAŞTIRILMASI](https://avesis.gazi.edu.tr/advisingTheses/details/495623ba-24f7-4e5e-b941-e0b678292005/oai). *2015 practical article citation.*
- R. Emmanuel Trujano (2021). [The Influence of Item Discrimination on Misclassification of Test Takers](https://doi.org/10.35670/1667-4545.v21.n3.36294). *2014 software article citation, 2015 practical article citation.*
- Demet Alkan (2023). [İngilizce seviye belirleme sınav sonuçları üzerinde bilgisayarda bireyselleştirilmiş sınıflama testi yaklaşımının uygulanması](https://avesis.hacettepe.edu.tr/advisingTheses/details/c249208d-5b3d-4ff7-9380-cced20ed6d64/oai). *2015 practical article citation.*
- Brent A. Stevenor et al. (2024). [Examining the Reliability and Validity of the ALS Certification Examinations with the Inclusion of Clinical Judgment: An Update on the ALS Examination Redesign](https://doi.org/10.1080/10903127.2024.2379879). *2015 practical article citation.*
- Stefan Kilian Schauber et al. (2025). [Challenging the norm: Length of exams determined by classification accuracy or reliability](https://doi.org/10.1111/medu.15742). *2014 software article citation.*
- Ayşenur ERDEMİR et al. (2025). [Comparison of Models for Simultaneous Estimation of Overall Score and Subscores: Estimation Accuracy, Reliability, and Classification Accuracy](https://doi.org/10.21031/epod.1748835). *2015 practical article citation.*
- Humberto Hildebrando Pérez León Ibáñez (2025). [Una aproximación inicial a la optimización de la clasificación de estudiantes en evaluaciones de gran escala](https://doi.org/10.36901/em.v10i1.1702). *2015 practical article citation.*
- Kübra Atalay Kabasakal et al. (2025). [Using Testlets in Education: eTIMSS 2019 as an Example](https://doi.org/10.15390/eb.2025.14104). *2014 software article citation.*
- Ayşenur ERDEMİR et al. (2026). [An Application of the Response Vector for Mastery Method of Standard Setting in Comparison with the Extended-Angoff and Cluster Analysis Methods](https://doi.org/10.21031/epod.1759258). *2014 software article citation.*
- 少杰 王 (2026). [The Effect of Outlying Common Items on Test Equating: A Perspective on Accuracy and Equity](https://doi.org/10.12677/ap.2026.167353). *2014 software article citation.*

### Additional full-text search leads (verification pending)

These records were returned by an exact package-name full-text index search.
They are leads for review, not a claim that each paper cites or uses cacIRT.

- นริศรา เสือคล้าย (2016). [ประสิทธิภาพของการประมาณค่าดัชนีการจำแนกประเภทตามทฤษฎีการตอบสนองข้อสอบภายใต้เงื่อนไขที่แตกต่างกัน](https://doi.org/10.58837/chula.the.2016.202). [Index record](https://openalex.org/W4386373287).
- Serpil Çelikten et al. (2019). [BAYESIAN VE NONBAYESIAN KESTİRİM YÖNTEMLERİNE DAYALI OLARAK SINIFLAMA İNDEKSLERİNİN TIMSS-2015 MATEMATİK TESTİ ÜZERİNDE İNCELENMESİ](https://doi.org/10.17522/balikesirnef.566446). [Index record](https://openalex.org/W2956012335).
- SERPİL ÇELİKTEN DEMİREL (2021). [KÜMÜLATİF, İDEAL NOKTA VE KARMA MODELLER ALTINDA BAYESIAN VE NONBAYESIAN YÖNTEMLER İLE YETENEK KESTİRİMLERİNİN DOĞRULUĞUNUN VE SINIFLAMA İNDEKSLERİNİN İNCELENMESİ](https://avesis.gazi.edu.tr/advisingTheses/details/ed9527c9-906d-4188-819f-a297282b8ede/oai). [Index record](https://openalex.org/W7241472118).
- Sébastien Béland et al. (2022). [A Comparison of Modern and Popular Approaches to Calculating Reliability for Dichotomously Scored Items](https://doi.org/10.1177/01466216221084210). [Index record](https://openalex.org/W4223957752).
- Nurşah Yakut (2022). [Madde Tepki Kuramı Kapsamında Sınıflama Doğruluğu İndekslerinin Karşılaştırılması](https://avesis.gazi.edu.tr/advisingTheses/details/d55b9d11-9a26-4f43-ac6c-bb2b66142788/oai). [Index record](https://openalex.org/W7241683519).
- Hyunsuk Han (2022). [The Utility of Receiver Operating Characteristic Curve in Educational Assessment: Performance Prediction](https://doi.org/10.3390/math10091493). [Index record](https://openalex.org/W4225257009).
- Ângela Tavares Paes et al. (2025). [Assessing the Quality of Examination Questions in Medical Education: A Classical Test and Item Response Theory Approach in a Morphology Course](https://doi.org/10.4236/ce.2025.166058). [Index record](https://openalex.org/W4411842804).

For the discovery methodology and instructions for maintaining this
bibliography, see [literature discovery notes](docs/literature.md).

## License

Released under the GNU General Public License, version 2 or (at your option)
any later version (SPDX: GPL-2.0-or-later), as specified in
[DESCRIPTION](DESCRIPTION). See [LICENSE](LICENSE) for the GPL version 2 text.
