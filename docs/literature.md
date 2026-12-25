# Research and bibliography

Papers, theses and other works that use or cite cacIRT. This list is not
exhaustive. Please share additions through the [issue tracker](https://github.com/quinn-lathrop/cacIRT/issues).

## Primary publications and methods

- Lathrop, Q. N. (2014). [R Package cacIRT: Estimation of Classification Accuracy and Consistency Under Item Response Theory](https://doi.org/10.1177/0146621614536465). *Applied Psychological Measurement*, 38(7), 581–582.
- Lathrop, Q. N. (2015). [Practical Issues in Estimating Classification Accuracy and Consistency with R Package cacIRT](https://doi.org/10.7275/43vm-p442). *Practical Assessment, Research & Evaluation*, 20(18). [Open PDF via ERIC](https://files.eric.ed.gov/fulltext/EJ1076011.pdf).
- Lathrop, Q. N., & Cheng, Y. (2014). [A Nonparametric Approach to Estimate Classification Accuracy and Consistency](https://doi.org/10.1111/jedm.12048). *Journal of Educational Measurement*, 51(3), 318–334. (Also indexed as a citation to the package DOI.)
- Lathrop, Q. N., & Cheng, Y. (2013). [Two Approaches to Estimation of Classification Accuracy Rate Under Item Response Theory](https://doi.org/10.1177/0146621612471888). *Applied Psychological Measurement*, 37(3), 226–241.
- Lee, W. (2010). [Classification consistency and accuracy for complex assessments using item response theory](https://doi.org/10.1111/j.1745-3984.2009.00096.x). *Journal of Educational Measurement*, 47, 1–17.
- Lee, W., Hanson, B. A., & Brennan, R. L. (2002). [Estimating consistency and accuracy indices for multiple classifications](https://doi.org/10.1177/014662102237797). *Applied Psychological Measurement*, 26, 412–432.
- Rudner, L. M. (2001). [Computing the expected proportions of misclassified examinees](https://openpublishing.library.umass.edu/pare/article/1389/galley/1340/download/). *Practical Assessment, Research & Evaluation*, 7(14), 1–5.
- Rudner, L. M. (2005). [Expected classification accuracy](https://openpublishing.library.umass.edu/pare/article/1646/galley/1597/download/). *Practical Assessment, Research & Evaluation*, 10(13), 1–4.

Also see the [NCME software database entry](https://ncme.org/resources/professional-learning/software-database/cacirt/)
and the [CRAN package](https://CRAN.R-project.org/package=cacIRT).

## Confirmed package use

These works explicitly report using cacIRT. Related theses and articles are
listed separately, not counted as independent studies.

- Narissara Suaklay (นริศรา เสือคล้าย) (2016). [The Efficiency of Classification Indices Estimations Based on Item Response Theory Under Different Conditions](https://doi.org/10.58837/chula.the.2016.202). Doctoral dissertation, Chulalongkorn University. Used cacIRT for Rudner and Lee indices; Guo's method was coded separately. The reference lists version 1.4. [Thesis](https://digiverse.chula.ac.th/Info/item/dc:16509), p. 94 (PDF p. 111), reference p. 207 and Appendix B pp. 220, 225, 231 (loads `library(cacIRT)`). [OpenAlex](https://openalex.org/W4386373287).
- Serpil Çelikten & Mehtap Çakan (2019). [Investigation of Classification Indices on TIMSS-2015 Mathematic-Subtest Through Bayesian and Nonbayesian Estimation Methods](https://doi.org/10.17522/balikesirnef.566446). Used cacIRT for individual Rudner-based accuracy and consistency on TIMSS 2015 mathematics data, with abilities estimated by `mirt`. [Publisher PDF](https://dergipark.org.tr/tr/download/article-file/748222#page=11), p. 115. [OpenAlex](https://openalex.org/W2956012335).
- Serpil Çelikten Demirel (2021). [Investigation of Accuracy of Ability Estimations and Classification Indices Under Cumulative, Ideal Point and Mixed Model with Bayesian and Nonbayesian Methods](https://tezara.org/theses/677928). Doctoral dissertation, Gazi University. Used cacIRT for conditional and marginal Rudner indices, pp. 66–67 (*Sınıflama İndekslerinin Elde Edilmesi*). [University thesis listing](https://gef-egitimbilimleri-olcmedegerlendirme.gazi.edu.tr/view/page/295768/mezunlarimiz); catalog no. 677928, AVESİS PDF file ID 680b274f-1f30-44b1-9005-9acea1a3384f (PDF p. 84 onward; signed URL expires). [OpenAlex](https://openalex.org/W7241472118).
- Sébastien Béland & Carl F. Falk (2022). [A Comparison of Modern and Popular Approaches to Calculating Reliability for Dichotomously Scored Items](https://doi.org/10.1177/01466216221084210). Generated dichotomous 2PL item responses in both simulations; Study 2 names `sim()`. The references specify cacIRT 1.4. [Full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC9118929/), Study 1 and Study 2 methods. [OpenAlex](https://openalex.org/W4223957752).
- Hyunsuk Han (2022). [The Utility of Receiver Operating Characteristic Curve in Educational Assessment: Performance Prediction](https://doi.org/10.3390/math10091493). Generated response vectors with cacIRT; `ROCR` computed AUC and ROC curves. [Full text](https://www.mdpi.com/2227-7390/10/9/1493), Section 3. [OpenAlex](https://openalex.org/W4225257009).
- Nurşah Yakut (2022). [Comparison of Classification Accuracy Indices Under the Item Response Theory](https://avesis.gazi.edu.tr/yonetilen-tez/d55b9d11-9a26-4f43-ac6c-bb2b66142788/madde-tepki-kurami-kapsaminda-siniflama-dogrulugu-indekslerinin-karsilastirilmasi). Master's thesis, Gazi University. The abstract confirms cacIRT calculated accuracy, consistency and bias; `irtoys` generated data. Basis of Yakut & Önen (2025). [OpenAlex](https://openalex.org/W7241683519).
- Oscar González et al. (2022). [How Accurate and Consistent Are Score-Based Assessment Decisions? A Procedure Using the Linear Factor Model](https://doi.org/10.1177/10731911221113568). Used cacIRT with population item parameters as a simulation comparison. [Full text](https://pmc.ncbi.nlm.nih.gov/articles/PMC10807789/).
- Elif Kaya et al. (2022). [IRT-based classification analysis of an English language reading proficiency subtest](https://doi.org/10.1177/02655322211068847). Used cacIRT to calculate classification accuracy and consistency for the reading subtest. [Full text](https://research-repository.st-andrews.ac.uk/bitstream/handle/10023/27255/Kaya_2022_LT_IRT_based_classification_AAM.pdf?sequence=1).
- Nurşah Yakut & Emine Önen (2025). [Comparison of Classification Accuracy and Consistency Indices Under the Item Response Theory](https://doi.org/10.5281/zenodo.15075438). Used cacIRT for simulated classification-index comparisons; based on Yakut's 2022 thesis ([article PDF](https://dergipark.org.tr/en/download/issue-file/86473#page=96), p. 90). [Publisher](https://dergipark.org.tr/en/pub/ijesp/article/1665304).

## Indexed citations

OpenAlex indexes these works as citing the package DOI or software articles;
their software use has not been independently verified.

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
- Ayşenur Erdemir et al. (2025). [Comparison of Models for Simultaneous Estimation of Overall Score and Subscores: Estimation Accuracy, Reliability, and Classification Accuracy](https://doi.org/10.21031/epod.1748835). *2015 practical article citation.*
- Humberto Hildebrando Pérez León Ibáñez (2025). [Una aproximación inicial a la optimización de la clasificación de estudiantes en evaluaciones de gran escala](https://doi.org/10.36901/em.v10i1.1702). *2015 practical article citation.*
- Kübra Atalay Kabasakal et al. (2025). [Using Testlets in Education: eTIMSS 2019 as an Example](https://doi.org/10.15390/eb.2025.14104). *2014 software article citation.*
- Ayşenur Erdemir et al. (2026). [An Application of the Response Vector for Mastery Method of Standard Setting in Comparison with the Extended-Angoff and Cluster Analysis Methods](https://doi.org/10.21031/epod.1759258). *2014 software article citation.*
- 少杰 王 (2026). [The Effect of Outlying Common Items on Test Equating: A Perspective on Accuracy and Equity](https://doi.org/10.12677/ap.2026.167353). *2014 software article citation.*

## Other mentions

- Ângela Tavares Paes et al. (2025). [Assessing the Quality of Examination Questions in Medical Education: A Classical Test and Item Response Theory Approach in a Morphology Course](https://doi.org/10.4236/ce.2025.166058). Section 4.2 names cacIRT as an available package but reports using `mirt`. [Full text](https://www.scirp.net/journal/paperinformation?paperid=143673). [OpenAlex](https://openalex.org/W4411842804).

## Sources

OpenAlex search on 2026-12-24:
[package DOI (2)](https://api.openalex.org/works?filter=cites:W4399504560),
[2014 article (7)](https://api.openalex.org/works?filter=cites:W2324958957),
[2015 article (12)](https://api.openalex.org/works?filter=cites:W2473791957),
and [package-name full text (29)](https://api.openalex.org/works?filter=fulltext.search:cacIRT).
After deduplication by work ID and excluding the package itself, two software
papers and one unrelated 1979 record, 27 works remained. Seven full-text leads
were verified on 2026-12-25: six uses and one mention. The resulting discovery
set contains nine confirmed-use publications, 16 indexed citations, one
mention and the nonparametric paper listed under primary publications.
Publication years may reflect online-first dates.
