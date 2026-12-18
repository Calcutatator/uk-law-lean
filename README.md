# UK statute book audit

## Start here

This project runs UK legislation through Lean, the proof checker mathematicians use to catch mistakes.

- **See what it found:** [64 wording mistakes in 48 Acts and instruments](results/2026-12-11/wording-register/REPORT.md), such as a deadline of 31 November and an Act that gets its own name wrong.
- **Look up a provision:** [when it came into force in each of the four nations](results/2026-12-11/territory-orders/index.html).
- **How much is covered:** [196,967 Acts and instruments screened](#share-of-the-published-statute-book), 79.4% of UK-made legislation. 732,532 of 2,748,440 commencement and territory questions are still open.
- **Help out:** [CONTRIBUTING.md](CONTRIBUTING.md) explains how to report a mistake in a law, check one of our answers or close open questions. No legal or Lean background is needed for the first two.

## Summary

The December 2026 verification screens UK Acts and instruments, devolved legislation, historical records and EU-origin material in the available bulk datasets. It checks citation inventories, tagged official references and text-rule matches in Lean. The register distinguishes wording defects from publication discrepancies. It includes some provisions whose deadlines have passed. **The project formalizes selected rules in Lean. Full UK law coverage remains open.**

- [11 December verification report](results/2026-12-11/REPORT.md)
- [Search 64 documented wording defects in 48 Acts and instruments](results/2026-12-11/wording-editions/index.html) · [Register](results/2026-12-11/wording-register/REPORT.md)
- [Evidence for each finding, with 54 dated XML matches and ten original-text reviews](results/2026-12-11/wording-editions/REPORT.md)
- [Look up a provision in England, Wales, Scotland and Northern Ireland](results/2026-12-11/territory-orders/index.html) · [Evidence across 1,097 primary registrations and 687,110 addresses](results/2026-12-11/territory-orders/REPORT.md)
- [Original 2010–2025 counts](results/2026-12-11/primary-series-2010/REPORT.md) and [515,124 questions resolved by later reviews](results/2026-12-11/territory-orders/REPORT.md)
- [Income tax rates and the savings calculation](results/2026-12-11/income-tax-rates/REPORT.md), [company taxation](results/2026-12-11/primary-2010/tax-parts/REPORT.md) and [the published Patent Box formula](results/2026-12-11/tax-publications/REPORT.md)
- [Data protection, capacity in Scotland and complaint deadlines](results/2026-12-11/primary-2018/data-protection-followup/REPORT.md)
- [2013–2025 annual figures before conflict review](results/2026-12-11/primary-span/REPORT.md)
- [Review of all 34 conflicting commencement results](results/2026-12-11/primary-span-conflicts/REPORT.md)
- [2009 primary legislation](results/2026-12-11/primary-2009/REPORT.md), [52,076 original addresses](results/2026-12-11/primary-2009/original-timing/REPORT.md) and [265,180 address and territory pairs](results/2026-12-11/primary-2009/territory-review/REPORT.md)
- [2009 changes](results/2026-12-11/primary-2009/effects/REPORT.md), [213 secondary instruments](results/2026-12-11/primary-2009/appointments/REPORT.md) and [eight Scottish publication discrepancies](results/2026-12-11/primary-2009/edition-differences/REPORT.md)
- [2010 primary legislation, 91 registrations and 71,949 distinct original or dated addresses](results/2026-12-11/primary-2010/REPORT.md)
- [2011 commencement, territorial scope and repeals across 58,176 addresses](results/2026-12-11/primary-2011/REPORT.md)
- [2011 follow-up on potentially surviving wording](results/2026-12-11/primary-2011/continuity/REPORT.md), [comparison including inserted words](results/2026-12-11/primary-2011/continuity-blocks/REPORT.md) and [Scottish public records duties](results/2026-12-11/primary-2011/public-records/README.md)
- [2012 provision-level commencement, territorial scope and repeals](results/2026-12-11/primary-2012/REPORT.md)
- [2013 timing, appointments and savings](results/2026-12-11/primary-2013/REPORT.md)
- [2014 provision and commencement review](results/2026-12-11/primary-2014/REPORT.md)
- [Expiry and revocation evidence for 2024–2025 registrations](results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/removal-authorities/REPORT.md) and [2026 registrations](results/2026-12-11/published-inventory/secondary-archive/2026-effects/REPORT.md#original-expiry-and-revocation-authorities)
- [Recompile the 200 latest evidence files and check the reported totals](results/2026-12-11/followup-replay/REPORT.md)
- [Axiom dependencies of every compiled UKLaw library and test module](results/2026-12-11/library-axioms/REPORT.md)
- [Coverage and proof receipts](results/2026-12-11/coverage.json)
- [Reviewed evidence](results/2026-12-11/reviewed-evidence.json) and [Lean witnesses](results/2026-12-11/Reviewed.lean)
- [Official catalogue reconciliation and gaps](results/2026-12-11/published-inventory/REPORT.md)
- [Expanded catalogue check for 8,241 registrations](results/2026-12-11/published-inventory/expanded/REPORT.md)
- [Historical catalogue and edition links for 37,684 primary registrations](results/2026-12-11/published-inventory/historical/REPORT.md)
- [Secondary legislation catalogue and edition evidence](results/2026-12-11/published-inventory/secondary-archive/REPORT.md)
- [Source recovery and commencement checks for 230 registrations](results/2026-12-11/published-inventory/recovered-text/REPORT.md)
- [Provision-level checks for 10 recovered commencement orders](results/2026-12-11/published-inventory/recovered-text/appointed-commencement/REPORT.md)
- [2026 commencement catalogue and checked amendments](results/2026-12-11/commencement-catalogue/REPORT.md)
- [10 December report](results/2026-12-10/REPORT.md), [reference review queue](results/2026-12-10/reference-review-queue.csv) and [text review queue](results/2026-12-10/text-review-queue.csv)
- [Bulk-access research](research/uk-bulk-access.md)

## Legal rules in Lean

The [status review](research/formalization-status.md) distinguishes three questions. Does the source contain the words? Did they come into force for a particular case? What follows from the rule under stated assumptions? The project answers the third question for selected provisions. A count of references or compiled theorems cannot measure the share of UK law formalized.

Across the 2010–2025 series, 732,532 of 2,748,440 questions about commencement or territory remain open. A whole start date can belong to a provision later amended or repealed. The [first reviews](results/2026-12-11/primary-followups/REPORT.md) resolved 45,310 pairs. A [further eight studies](results/2026-12-11/primary-followups-2/REPORT.md) resolved another 228,341 after excluding overlaps. [Comparing all four territories](results/2026-12-11/territory-profiles/REPORT.md) resolved 246 more and corrected 118 previously assigned historical dates or bounds to territorial exclusions.

Four [further studies](results/2026-12-11/territory-extensions/REPORT.md) resolved 62,477 more pairs. Their Lean models cover [compulsory purchase and woodland reporting](results/2026-12-11/high-speed-rail/REPORT.md), [import duty on declared goods](results/2026-12-11/primary-2018/cross-border-trade/REPORT.md), [energy enforcement undertakings](results/2026-12-11/primary-2023/energy/REPORT.md) and [consumer reviews and dispute resolution](results/2026-12-11/primary-2024/digital-markets/REPORT.md).

Three [later studies](results/2026-12-11/territory-decisions/REPORT.md) resolved 34,754 more pairs across the [Enterprise and Regulatory Reform Act 2013](results/2026-12-11/primary-2013/enterprise-reform/REPORT.md), the [Finance (No. 2) Act 2017](results/2026-12-11/primary-2017/finance-no2/REPORT.md) and the [Financial Services and Markets Act 2023](results/2026-12-11/primary-2023/financial-markets/REPORT.md). A separate [worker status, whistleblowing and dismissal review](results/2026-12-11/worker-protection/REPORT.md) checks worked cases against eight Supreme Court judgments. It stays outside the pair totals.

Three more reviews, each [checked independently against the official texts](results/2026-12-11/territory-reviews/REPORT.md), resolved **27,100 further pairs**: 10,088 in the [Investigatory Powers Act 2016](results/2026-12-11/primary-2016/investigatory-powers/REPORT.md), 9,608 in the [National Security Act 2023](results/2026-12-11/primary-2023/national-security/REPORT.md) and 7,404 in the [Online Safety Act 2023](results/2026-12-11/primary-2023/online-safety/REPORT.md). Amending provisions whose extent follows the enactment they amend stay open in every territory, including 708 pairs in the 2016 Act. The same check found that the annual reviews had dated such amending provisions by the territorial label of the amending Act. A scan of every Act found 162 with a rule of this kind. A [correction](results/2026-12-11/territory-reopenings/REPORT.md) withdraws **86,952 dates** in 132 of them and reopens the pairs. It keeps 8,325 dates where the provision amended is published as extending to one jurisdiction only and the territory is in it; labels covering several jurisdictions proved unreliable when sampled and are not used. Acts without such a rule, and 19,879 dates that Act reviews gave to amending provisions, have not been re-examined. A [general reader of commencement instruments](results/2026-12-11/order-clauses/REPORT.md) then dated **89,932 pairs** in 219 Acts: 61,555 from the instrument clause the changes feed points to, 3,199 from commencement tables in instrument Schedules, 23,350 from the Act's own commencement section and 1,828 from the Royal Assent default where an Act makes no commencement provision. A date is accepted only where the words start the whole provision on one stated day and the dated edition still shows the provision as text in force; a clause that completes an earlier partial start gives an upper bound only, and named exceptions are left open. An instrument is not read where another of its articles limits the commencing article or where it also rewrites the Act's text. Nine independent checks of 459 sampled dates found ten errors, each now excluded by rule; no fresh sample has been drawn since the last rule was added. A [second study](results/2026-12-11/unstarted-provisions/REPORT.md) records **9,161 pairs** in 50 Acts as having no start day appointed: the provision is still marked prospective, its commencement clause leaves the day to be appointed, and no instrument in the official cache names it. The finding means no appointment was found in that cache at the review date; the last of four independent checks confirmed 45 of 45 sampled records. A [third](results/2026-12-11/legislature-extent/REPORT.md) closes **17,803 pairs** in 125 Acts of the Scottish Parliament, the Northern Ireland Assembly and Senedd Cymru as outside the territory, on the statutory limit that such an Act cannot form part of the law of another jurisdiction.

Of the 1,197 addresses with different recorded past dates across territories, 1,010 require different starts. The remaining 187 involve upper bounds that allow a common start. [The proof](UKLaw/Interpretation/TerritoryProfiles.lean) checks that distinction. Territorial variation alone is no evidence of a drafting error.

In the [2026–27 income tax example](results/2026-12-11/income-tax-rates/REPORT.md), £3,000 of ordinary income and £4,000 of savings remain after reliefs and allowances. The model calculates £800 before further reductions. Lean also proves that the savings bands partition the supplied savings exactly at every input. Scottish and Welsh taxpayer calculations and special cases are outside this model.

The 2009 models include [construction payments](results/2026-12-11/primary-2009/construction-payments/REPORT.md), [requests to study or train](results/2026-12-11/primary-2009/education-appointments/REPORT.md) and [the transition between perpetuity rules](results/2026-12-11/primary-2009/perpetuities/REPORT.md). The last review also traces one Schedule published under two different XML identifiers.

The 2009 studies model [Northern Ireland financial assistance and the emergency fuel scheme](results/2026-12-11/primary-2009/ni-financial-assistance/REPORT.md) and [the phased changes to the Welsh curriculum](results/2026-12-11/primary-2009/welsh-curriculum/REPORT.md).

The 2010 models cover [bribery and corporate liability](results/2026-12-11/primary-2010/bribery/REPORT.md), [indirect discrimination in Essop and Naeem](results/2026-12-11/primary-2010/equality-essop/REPORT.md), [direct employment discrimination](results/2026-12-11/primary-2010/equality-direct/REPORT.md), [debt relief](results/2026-12-11/primary-2010/debt-relief/REPORT.md), [flood and coastal erosion](results/2026-12-11/primary-2010/flood/REPORT.md) and [Northern Ireland budget limits](results/2026-12-11/primary-2010/ni-budget/REPORT.md). The [original address proof](results/2026-12-11/primary-2010/original-scope/REPORT.md) accounts for all 54,033 original addresses. The [territorial assessment](results/2026-12-11/primary-2010/REPORT.md#commencement-by-address-and-territory) also checks 161 commencement instruments and distinguishes initial dates from later changes.

The [2011 review](results/2026-12-11/primary-2011/REPORT.md#a-worked-legal-rule) includes a proof of the 20% threshold for collective investment schemes. It shows when incomplete information can still establish the outcome for every possible classification of the remaining value.

The 2012 studies include [remedies for a consumer's misrepresentation](results/2026-12-11/primary-2012/consumer-insurance/REPORT.md), [minimum alcohol prices in Scotland](results/2026-12-11/primary-2012/minimum-price/REPORT.md), [the Scottish land registration transition](results/2026-12-11/primary-2012/land-registration/REPORT.md) and [Northern Ireland borrowing powers and repeal](results/2026-12-11/primary-2012/ni-budget/REPORT.md). These examples show what the proofs establish about a particular legal question once the relevant facts and interpretation are supplied.

The [Welsh school funding model](results/2026-12-11/published-inventory/secondary-archive/2026-effects/school-funding/REPORT.md) checks a replacement instrument, bilingual corrections and notice deadlines. The [Northern Ireland waiting model](results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/ni-waiting/REPORT.md) checks four misnumbered references and the evidence needed to apply an exception. The [qualifications model](results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/qualification-charges/REPORT.md) checks fee tables, refunds and territorial revocations.

The Lean library also models selected commencement and repeal rules for Westminster, Scotland, Wales and Northern Ireland. It applies legal transitions to arbitration appeals, leasehold commencement, Welsh listed-building protection, Scottish rent arrears and Scottish hospital appeals. The [primary legislation inventory](results/2026-12-11/primary-scope/REPORT.md) shows where the acquired evidence can establish the applicable commencement rule. [The status and sources](research/formalization-status.md) describe the legal rules and where UK-wide coverage remains unverified. Run `lake build` to check the library and its accompanying proofs. The [publication review](results/2026-12-11/model-review/REPORT.md) records two incorrect Act links discovered during this work.

The [provision commencement ledger](results/2026-12-11/provision-commencement/REPORT.md) adds Lean checks for 2,137 commencement stages in eight official changes feeds, with 975 stage dates matched to passages in the cited Act or order. Its proof replay uses the checked ledger and the Lean library.

The [English leasehold order model](results/2026-12-11/leasehold-order/REPORT.md) checks 41 appointment and six saving clauses against the pinned source inventory. It models the four commencement dates and the treatment of earlier proceedings.

The [instrument commencement inventory](results/2026-12-11/instrument-commencement/REPORT.md) records readable start dates from the bulk corpus and independently checked examples from official XML. It includes three historical Scottish orders whose dates were verified against the original prints, with Lean proofs that their written start and end dates have no day between them.

The parliamentary scrutiny review checks the 2000 Lords annulment of election rules, the 2020 approval dates for England’s first restrictions, and the public-health power construed by the Court of Appeal in Dolan. [Parliamentary records and Lean proofs](results/2026-12-11/parliamentary-scrutiny/REPORT.md)

The [Brexit commencement audit](results/2026-12-11/exit-day-commencement/REPORT.md) uses the exit-day and implementation-period definitions, statutory deferral and eight exceptions to check 506 readings across 505 instruments. The evidence includes the limited VAT appointment, the omitted Welsh seed potatoes stage and three misdirected annotation links.

The [electoral commencement audit](results/2026-12-11/electoral-commencement/REPORT.md) checks English election dates and purpose-specific starts in 59 official orders. It also verifies eight year changes under the 2025 postponement order, a separate Surrey change and the revocation that prevented the 2026 postponement order from taking effect.

The [provision changes audit](results/2026-12-11/provision-changes/REPORT.md) checks 1,700 recorded removals, substitutions and word edits in Lean. A separate model covers when the Finance Act 2025's Schedule 4 Part 3 amendments apply, including the two omissions named by three surviving tax references.

The [territorial provision audit](results/2026-12-11/provision-versions/REPORT.md) checks evidence for 276,355 variants of published text. It recovers whole official XML for all 71 primary registrations in 2026, including 11 additional Welsh editions. The dissolution and criminal-libel models check legal dates and savings against the operative Acts and instruments.

The [2026 primary commencement audit](results/2026-12-11/primary-commencement/REPORT.md) checks 233 timing readings for all 71 Acts and Measures. It records appointments, automatic fallback days, deadlines and deemed commencement, with source receipts for the original Acts and all 71 changes feeds.

The [2026 provision assessment](results/2026-12-11/provision-assessment/REPORT.md) connects published commencement records to the governing clauses, the dated text and later effects at 44,351 provision addresses. It verifies an incorrect Finance Act date in the changes feed and models the material affected by the statutory change. The [football entry and Welsh tribunal models](results/2026-12-11/primary-substantive/REPORT.md) check the offence, its defences, the tribunal membership rule and a statutory reporting deadline.

The [2026 legal start and ending assessment](results/2026-12-11/primary-lifecycle/REPORT.md) builds on the same addresses using direct statutory dates, commencement exceptions and remainder appointments. Its models cover the Scottish championship review and building-safety levy expiry and the pension consolidation report and downstream repeals.

The [2025 commencement assessment](results/2026-12-11/primary-2025/REPORT.md) covers 36,114 provision addresses across all 68 primary registrations. It verifies two incorrect Planning and Infrastructure Act feed dates, a premature Welsh commencement entry and five Welsh provisions shown with ordinary wording ahead of their start dates. Its Lean models check the Renters’ Rights Act notice and database transitions, the linked Welsh planning amendment and the General Cemetery Act’s event-dependent starts.

The 2024 assessment reconciles all 53 primary registrations. Lean models check selected Horizon relief, Scottish children’s rights, hospital parking, asylum and trade rules. The audit verifies five incorrect commencement entries and a spelling error in a procurement commencement schedule. [2024 Acts and Measures in Lean](results/2026-12-11/primary-2024/REPORT.md)

The 2023 assessment compares commencement and later effects at 53,568 provision addresses across all 69 primary registrations. It verifies the complete changes feeds of 114 related instruments and confirms duplicate paragraph numbering in Energy Act 2023 section 334(3). Lean also checks selected procurement, nationality and Online Safety Act communications rules. [2023 Acts and Measures in Lean](results/2026-12-11/primary-2023/REPORT.md)

The 2022 assessment checks 40,162 provision addresses across all 93 primary registrations and covers 138 original commencement instruments. Lean checks selected ground rent and defective premises rules, including limitation and contribution. The source review verifies two further wording defects and two sets of commencement discrepancies. [2022 Acts and Measures in Lean](results/2026-12-11/primary-2022/REPORT.md)

The 2021 assessment checks 34,563 provision addresses across all 70 primary registrations. Lean also checks selected rules on fire safety, the Northern Ireland budget transition, Scottish forensic medical services and Scottish secure tenancies. [2021 Acts and Measures in Lean](results/2026-12-11/primary-2021/REPORT.md)

The 2020 assessment verifies all 61 originals and 57 dated editions and checks commencement evidence at 44,054 provision addresses. Lean also checks selected Sentencing Code and Coronavirus Act rules. [2020 Acts and Measures in Lean](results/2026-12-11/primary-2020/REPORT.md)

The 2019 assessment checks 17,441 provision addresses across all 53 primary registrations and verifies 80 related commencement instruments. Lean also checks selected Welsh, Scottish and Northern Ireland commencement rules and the civil partnership transitions. [2019 Acts and Measures in Lean](results/2026-12-11/primary-2019/REPORT.md)

The 2018 assessment checks 32,516 provision addresses across all 66 registrations and verifies 105 related commencement instruments. Lean checks 131 timing readings and selected rules on Welsh housing, Scottish prescription, the immigration data exemption and navigation byelaws. [2018 Acts and Measures in Lean](results/2026-12-11/primary-2018/REPORT.md)

The 2017 assessment checks 33,832 provision addresses across all 48 registrations and verifies all 99 related commencement instruments and their changes. The territorial reassessment establishes a whole commencement date or bound in 18,682 provision–territory rows. It also checks selected Scottish contract rights and provider age-assurance rules. [2017 Acts and Measures in Lean](results/2026-12-11/primary-2017/REPORT.md)

The territorial appointment review rereads 884 distinct instruments from the 2017–2025 assessments. Lean checks 1,305 assertions for the revised scope and timing readings. [Territorial commencement review](results/2026-12-11/territorial-appointments/REPORT.md)

The 2016 assessment verifies all 87 original texts and checks 193 timing readings in Lean. It resolves two Northern Ireland assent discrepancies against the Assembly and original prints. [2016 Acts and Measures in Lean](results/2026-12-11/primary-2016/REPORT.md)

The Welsh carbon-budget model checks the dates and levels of the regulated targets, transfers and credit limits. It verifies the first statutory emissions results and records two defects in the original implementing regulations. [Welsh climate legislation in Lean](results/2026-12-11/primary-2016/climate-budgets/REPORT.md)

The 2015 assessment verifies all 69 original and dated texts and the 6,607 effects in the Acts’ changes feeds. Lean checks 162 timing readings. [2015 Acts and Measures in Lean](results/2026-12-11/primary-2015/REPORT.md)

The [post-Brexit revocation schedule](results/2026-12-11/assimilated-law/REPORT.md) checks all 587 rows against the seven exceptions in S.I. 2023/1143. It records unresolved identities and the different scope of three Northern Ireland exceptions.

The [assimilated law catalogue check](results/2026-12-11/assimilated-law/dashboard/REPORT.md) verifies status counts for 6,921 government records. It also checks the scope and date of an appointed financial-services revocation and records where the catalogue labels need provision-level evidence.

The [EU transition timing audit](results/2026-12-11/assimilated-law/eu-transition-timing/REPORT.md) queries the EU Publications Office for all 39,689 EU-origin identifiers in the screened UK catalogue. It checks recorded entry, application and validity dates in Lean, links 2,598 UK status rows, and verifies the original timing clauses and selected phases of 16 financial regulations.

The [Windsor Framework audit](results/2026-12-11/assimilated-law/windsor-framework/REPORT.md) inventories 395 entries across five annexes and checks the rules for additions, replacements, scope and application dates. It covers the November AI and forced-labour decisions, the declined Customs Code brake request, and the separate route for a January 2021 official-controls amendment.

The [Assembly application audit](results/2026-12-11/assimilated-law/windsor-framework/application/REPORT.md) matches all 52 published acts in two Assembly listings to the Official Journal. It checks specified commencement, transposition and application clauses, verifies the product liability and deforestation transitions, and records the missing separator in the English craft geographical indications regulation.

The [financial-services revocation audit](results/2026-12-11/assimilated-law/financial-revocation/REPORT.md) checks 463 entries in 29 appointments, including the scope removed before an appointment took effect, and models selected rules that survive revocation.

The [review of unmatched financial entries](results/2026-12-11/assimilated-law/financial-status/REPORT.md) traces the other 89 named entries through 7,298 official changes records. It applies the statutory commencement and incorporation rules and records the remaining questions about continuing application.

The [precedent follow-up](results/2026-12-11/judicial-precedent/REPORT.md) tests selected rules for deciding when an earlier judgment binds a court. It includes examples from all three UK legal jurisdictions and separate checks for devolution and Scottish compatibility issues.

The [Supreme Court catalogue](results/2026-12-11/supreme-court-catalogue/REPORT.md) reconciles all 1,620 public dockets in the 11 December snapshot and 1,031 distinct neutral citations, including citations that appear on more than one docket.

The [Supreme Court judgment index](results/2026-12-11/supreme-court-judgments/REPORT.md) checks all 1,260 court-hosted PDF and HTML editions linked by the snapshot. It matches 1,030 catalogue citations to judgment headings, reviews the remaining costs decision separately and confirms four citation errors in judgments.

The [statutory interpretation models](results/2026-12-11/statutory-construction/REPORT.md) cover correction of drafting errors, Parliamentary material under *Pepper v Hart*, the Human Rights Act interpretation and declaration routes, and the October 2026 statutory protection following *Mercer*.

The [holiday-pay audit](results/2026-12-11/holiday-pay/REPORT.md) models the effect of *Harpur* and *Agnew*, the current accrual rules, and the Great Britain and Northern Ireland filing routes. It confirms an additional wrong cross-reference in Northern Ireland's in-force holiday-pay regulations. The [tribunal time-limit audit](results/2026-12-11/tribunal-time-limits/REPORT.md) verifies all 37 relevant-date rows in the October 2026 commencement order.

## Replay the 11 December verification

The [follow-up replay](results/2026-12-11/followup-replay/REPORT.md) checks the selected 2009, 2010–2025 and wording evidence against the saved receipts. It uses the project files and installed toolchain.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.replay_followups --expect results/2026-12-11/followup-replay
~~~

The standalone reviewed witnesses use Lean 4.33.1. The corpus replay requires the archived inputs and dated cached official XML described in the [source ledger](results/2026-12-11/bulk-sources.json) and [dated source receipts](results/2026-12-11/dated-sources.json). Use the snapshots from the original run to reproduce its measurements.

```bash
audit_python() { uv run --python 3.12 --with 'duckdb==1.4.4' python "$@"; }
run_dir=.audit-cache/uk-verification-2026-12-11
review_dir=results/2026-12-11

lean +leanprover/lean4:v4.33.1 "$review_dir/Reviewed.lean"

mkdir -p .audit-cache/lawcodex-gb
curl -fL 'https://codeload.github.com/LawCodex/gb/tar.gz/af30e9b9ac0ac80f320f24829da8ef5a3c7a9d9c' \
  -o .audit-cache/lawcodex-gb/af30e9b.tar.gz
audit_python -m audit.bulk stage --output "$run_dir" \
  --live-lex .audit-cache/lex-gap-years-2026-12-10 \
  --mirror .audit-cache/legalize-uk/aaf22ec.tar.gz \
  --graph .audit-cache/lex-graph/core.zip \
  --lawcodex .audit-cache/lawcodex-gb/af30e9b.tar.gz
audit_python -m audit.bulk scan --output "$run_dir"
audit_python -m audit.bulk_proofs --indexed --run "$run_dir"
audit_python -m audit.text_proofs --run "$run_dir"
audit_python -m audit.dated --as-of 2026-12-06 --output "$run_dir/official-dec06" \
  --manifest results/2026-12-06/sources.json --manifest results/2026-12-10/official-sources.json
audit_python -m audit.dated --as-of 2026-12-11 --output "$run_dir/official-dec11" \
  --manifest "$review_dir/dated-sources.json"
audit_python -m audit.reviewed --offline --cases "$review_dir/review-cases.json" --output "$review_dir"
audit_python -m audit.verification_receipts --run "$run_dir" --review "$review_dir" \
  --dated "$run_dir/official-dec06" --dated "$run_dir/official-dec11"
audit_python -m unittest discover -s tests -v
```

The local run directory contains the full ledgers and generated Lean modules. In the bulk citation ledger, a `key` row records a numbered URI or division-scope key and its inventory value. A `query` row lists the ranks for the target, enclosing division and scope, and gives the occurrence count and checked outcome. The dated XML and text-rule ledgers each record the corresponding proof batch and row.

## Reproduce the bulk audit

These commands reproduce the 10 December baseline. Run from the repository root with Python 3.12, uv and Elan. The pinned Lex archive is dated 6 December 2026. Preserve the downloaded inputs to replay this exact run. The public Lex archive retains four weekly snapshots. The gap-recovery command uses the live service, so running it later supplies a newer supplement.

```bash
audit_python() { uv run --python 3.12 --with 'duckdb==1.4.4' python "$@"; }

audit_python -m audit.sources lex --all-years
audit_python -m audit.lex_gaps --output .audit-cache/lex-gap-years-2026-12-10
mkdir -p .audit-cache/legalize-uk .audit-cache/lex-graph
curl -fL 'https://codeload.github.com/legalize-dev/legalize-uk/tar.gz/aaf22ec8518256cffb72bf0116d185746f0f1634' \
  -o .audit-cache/legalize-uk/aaf22ec.tar.gz
curl -fL 'https://huggingface.co/datasets/i-dot-ai/lex-graph/resolve/1b7e68e4837906f4c61844f0fb9983033c1bb400/core.zip' \
  -o .audit-cache/lex-graph/core.zip
audit_python -m audit.bulk stage \
  --live-lex .audit-cache/lex-gap-years-2026-12-10 \
  --mirror .audit-cache/legalize-uk/aaf22ec.tar.gz \
  --graph .audit-cache/lex-graph/core.zip
audit_python -m audit.bulk scan
audit_python -m audit.bulk_proofs
audit_python -m audit.tagged
audit_python -m audit.reviewed
lean +leanprover/lean4:v4.33.1 results/2026-12-10/Reviewed.lean
audit_python -m audit.bulk_results
audit_python -m unittest discover -s tests -v
```

The dated official documents use the published crawl delay on a fresh cache. Large run products stay under `.audit-cache/uk-bulk-2026-12-06/`. That directory contains the full compressed candidate registers, the proof modules, the input ledger mapping proof positions to provision identifiers, and the queryable DuckDB database. The report and its receipts are tracked in `results/2026-12-10/`.

## Inventory the official XML exports

Place the Archives’ ZIP files or unpacked XML and Atom feeds in a dedicated directory. Use the date chosen for the audit. [Bulk-access request](research/national-archives-request.md) · [Package scope and access](research/uk-bulk-access.md)

```bash
audit_python -m audit.clml_bulk .audit-cache/national-archives \
  --as-of 2026-12-10 --output .audit-cache/official-intake-2026-12-10
```

The intake records each file’s SHA-256, edition, language and extent selector. It distinguishes whole-document XML, fragments and records with only PDF links. Its catalogue ledger reports the received Atom entries, and its effects ledger preserves effective dates, qualifications, savings and editorial application evidence. The summary reconciles the supplied catalogue entries to items with whole-document XML. It leaves the in-force denominator unset pending reconciliation of the Archives’ holdings and provision-level evidence.

## Original pilot

The first run screened UK Public General Acts enacted from 2020 through 2025. It checked literal citation targets against dated legislation.gov.uk XML and used the government's Lex export to look up targets outside the cohort. Its audit date was 6 December 2026.

- [Audit report](results/2026-12-06/REPORT.md)
- [Coverage and counts](results/2026-12-06/coverage.json)
- [Candidate references](results/2026-12-06/candidates.csv)
- [Manual sample review](results/2026-12-06/sample-review.csv)
- [Lean certificates](results/2026-12-06/Certificates.lean)
- [Source URLs and SHA-256 hashes](results/2026-12-06/sources.json)
- [Background research and first replay](research/uk-legislation-audit.md)

### Reproduce the pilot

Run these commands from the repository root on macOS or Linux with Python 3.12, uv and Elan. The official XML collection uses the service's published crawl delay and reuses cached responses on retry. Older target years are fetched from the bulk export. Raw inputs stay in the local `.audit-cache` directory. Lex keeps its public archive for four weeks, so replaying the data pipeline later requires the saved inputs. The checked Lean file is self-contained.

```bash
python3.12 -m audit.sources lex
python3.12 -m audit.sources cohort
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.certificates \
  > results/2026-12-06/Certificates.lean
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scan --download-targets
uv run --python 3.12 --with 'duckdb==1.4.4' python -m unittest discover -s tests -v
lean +leanprover/lean4:v4.33.1 results/2026-12-06/Certificates.lean
```

The scanner reads explicit citation markup and numbered citations in the operative text. It checks the written endpoints of citation ranges. It resolves section names with the published legislative titles and a subset of defined aliases. The candidate CSV records the citing passage, the target, the extraction method, the source context, and the available evidence. A Lex amendment record by itself supplies a lead because the bulk record omits the date and conditions for applying the effect.

The certificates check selected facts obtained from the published sources. The report records the legal or editorial context used to assess those facts. The source of legislation is The National Archives. Contains public sector information licensed under the Open Government Licence v3.0. [Legislation API](https://legislation.github.io/data-documentation/api/overview.html) · [Lex download archive](https://lex.lab.i.ai.gov.uk/#bulk-downloads) · [Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

## Share of the published statute book

The screened corpus holds text for **196,967 distinct Acts and instruments**. On 17 December 2026 the [legislation.gov.uk listing](https://www.legislation.gov.uk/all/data.feed) counted 359,556 items, so the corpus covers 54.8% of everything listed and **79.4% of UK-made legislation**.

| | Official listing | Text screened | Share |
| --- | ---: | ---: | ---: |
| UK secondary legislation | 156,564 | 141,526 | 90.4% |
| UK primary legislation, including local and historical Acts | 43,216 | 17,020 | 39.4% |
| **UK-made total** | **199,780** | **158,546** | **79.4%** |
| EU-origin regulations, decisions and directives | 159,778 | 38,421 | 24.0% |
| **Everything listed** | **359,556** | **196,967** | **54.8%** |

The corpus has text for 11,812 of 17,564 Public General Acts, 101,384 of 109,642 UK statutory instruments and 3,079 of 20,171 Local Acts. An item counts as screened when at least some of its text was checked; that does not mean every provision or edition was. The corpus was captured on 6–11 December 2026 and the official totals were read on 17 December. A few small series do not map one-to-one onto the official type names. These are shares of what the publisher lists and say nothing about how much law is in force. [Counts by series](results/2026-12-11/coverage.json)

## Licence

The code, Lean proofs and generated reports in this repository are licensed under the [Apache License 2.0](LICENSE).

Legislation text, identifiers and metadata reproduced or derived from legislation.gov.uk are Crown copyright and are used under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/). Contains public sector information licensed under the Open Government Licence v3.0. Nothing here is legal advice.
