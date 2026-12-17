# Health Act 2009 appointments

The [supplement](timing.jsonl.gz) adds 269 exact starts and 38 outer bounds to 383 original addresses left open in [the first review](../late-timing/REPORT.md). It excludes all 80 earlier dates. The combined 463 addresses include 76 with no whole date asserted. These are historical starts. They supply no current in-force percentage.

## Dates and exceptions

* [SI 2010/30](https://www.legislation.gov.uk/uksi/2010/30/made) starts ss.1–7, 11–13, 33 and 36, Schedule 1 and specified Schedule 3 material on 19 January. Its preamble records consultation under [s.40(9)–(12)](https://www.legislation.gov.uk/ukpga/2009/21/section/40/enacted). Sections 16–17 and unaffected parts of s.18 start on 15 February. Article 3(b) excludes certain references in four subsections. In s.18(8) the ledger accepts only paragraph (a). Sections 15 and Schedule 2 remain partial.
* Regulations under ss.8, 9(5) and 10 had an assent-day purpose. Article 4 completes the remainder on 1 April 2010. The first reporting period in s.9(2) began a year earlier. The effects feed records exclusions under SI 2010/279 on the commencement date. Application to particular providers is reserved.
* [WSI 2010/930](https://www.legislation.gov.uk/wsi/2010/930/made) records the consultation required by s.40(13) and starts Schedule 3 paragraphs 14–17 on 1 April 2010. Article 2(b) repeats the exception in SI 2010/30 article 2(e). It excludes amendments of the NHS (Wales) Act 2006, the very class entrusted to the Welsh Ministers under s.40(2)(a). The proof checks that literal mismatch. It leaves legal construction open. Only paragraph 18(1)(a) clearly concerns the separately appointed NHS Act 2006 amendments. The Welsh limb, shared material, s.19 and the Schedule as a whole remain open.
* [SI 2010/779](https://www.legislation.gov.uk/uksi/2010/779/made) starts a specified regulation-making purpose on 18 March, with the rest of s.25 by 24 May 2010. [SI 2010/1863](https://www.legislation.gov.uk/uksi/2010/1863/made) starts s.35 and Schedule 5 on 1 October 2010. [SI 2012/1902](https://www.legislation.gov.uk/uksi/2012/1902/made) starts ss.26–29 on 1 September 2012. Its separate article 2(e) reads “in so far at is relates” in the made XML. No correction is assumed. The partial references there and in [SI 2012/2647](https://www.legislation.gov.uk/uksi/2012/2647/made) give no whole start for s.38 or Schedule 6.
* [WSI 2023/1039](https://www.legislation.gov.uk/wsi/2023/1039/made) appoints s.31(2) alone on 26 September 2023. No start follows for s.31(1). Sections 14, 30 and 32 are also reserved.

## Different days by territory

[SI 2010/1068](https://www.legislation.gov.uk/uksi/2010/1068/made) was amended by [SI 2011/1255](https://www.legislation.gov.uk/uksi/2011/1255/made). The remaining s.22 stage was 1 October 2011 in England and [1 February 2012 in Wales](https://www.legislation.gov.uk/wsi/2011/2362/made). Section 23 was completed in [Northern Ireland on 1 March 2012](https://www.legislation.gov.uk/nisr/2012/68/made). Section 20 had a remaining stage on 6 April 2015 across the three named territories.

For s.21 the orders distinguish the new ss.7A–7C from the website provision in s.7D. The qualifying large-shop dates are 6 April 2012 in England, [31 October in Northern Ireland](https://www.legislation.gov.uk/nisr/2012/389/made) and [3 December in Wales](https://www.legislation.gov.uk/wsi/2012/1288/made). Other covered cases reach 6 April 2015. The ledger withholds the whole s.21, the rest of Schedule 4 and its introducing section. Seven Welsh changes records refer to article 3. The made XML places the matching words in article 2(3). The receipt preserves both references.

## Verification

The [receipt](coverage.json) checks 146 incoming commencement records, the original XML and later changes feeds for all twelve appointing instruments and the amending order. The selected 87 matched stages include qualified dates used only to bound or reserve a scope. [Lean](Checked.lean) checks 158 subject groups, split dates and disjointness with the first review against [the model](../../../../UKLaw/Legislation/HealthAppointments2009.lean). Python supplies the textual readings and grouping. Later omissions, individual applicability, qualifying shop status and the effect of savings remain separate.

Offline replay

    python -m audit.health_appointments_2009 --output .audit-cache/health-appointments/replay --expect results/2026-12-11/primary-2009/health-appointments
