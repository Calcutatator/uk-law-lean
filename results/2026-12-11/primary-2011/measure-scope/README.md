# Commencement scopes for the seven Welsh Assembly Measures of 2011

The [scope ledger](coverage.json) records 16 direct rules and 126 groups of provisions
from 19 orders. Of those appointed groups, 70 specify a whole start for the stated scope,
13 give a day by which the remainder had started, and 43 stay outside day-level findings.
A group can name several sections. Exclusions prevent a finding for both the excepted provision and its parent.

[Lean](Checked.lean) checks 549 queries against the encoded rules, using the [address dictionary](segments.json).
The checks include all 499 numbered sections with Wales as the query territory. Conditional on the
section extending there, 419 have a whole day, 42 have only a completion
bound and 38 lack a whole-day answer. The other queries exercise exceptions and territories.
These tests leave extent, repeal, savings, individual application and present force to separate enquiries.

## How the evidence was read

The [primary timing review](../primary-timing/coverage.json) supplies dates tied to approval in Council. The reader
checks the English and Welsh commencement clauses and listed limbs against their originals and dated editions.
It uses the original clauses for the domestic fire safety Measure, whose two dated texts omit them. Provision
addresses in this ledger follow the English edition. The [paired address review](../welsh-addresses/coverage.json)
retains differences between the two languages, including the learner transport end-date discrepancy.

For each [order](../welsh-orders/coverage.json), the reader checks the English made edition, authority, date and
changes feed. It also checks the Welsh made editions of seven orders for the specific issues below. It does
not certify translation equivalence. The assignment of the legal text to provision addresses is a reviewed
input to the proofs. Generic order readings are excluded from this calculation.

## Limits on the findings

- [Welsh Language Measure](https://www.legislation.gov.uk/mwa/2011/1/section/155/enacted).
  Section 155(3) preserves the extent of the 1993 provisions repealed.
  [Order 1413](https://www.legislation.gov.uk/wsi/2015/1413/made) appoints the remaining parts of sections
  144(3)(a) and 145(2) for Scotland and Northern Ireland on 6 July 2015. Article 3(e) includes section 144(3)(a)
  in the next day's remaining appointments and omits section 145(2). The rule for Part 5 excludes section 108.
  [Order 985](https://www.legislation.gov.uk/wsi/2015/985/article/2/made) already specifies 16:00 on 25 March 2015.
  [Order 969](https://www.legislation.gov.uk/wsi/2012/969/made) has two recorded effects about its own commencement.
  Its appointment list excludes section 69, among other exceptions. A partly excluded definition or purpose
  leaves the relevant parent open until a later sufficient rule is found.
- [Domestic fire safety](https://www.legislation.gov.uk/wsi/2013/2727/article/2/made).
  The 2014 and 2016 dates depend on the class of building and five exclusions. Neither establishes a whole
  day. The original power to prescribe particular matters in sections 1 and 3 cannot commence those sections
  in full.
- [Local government](https://www.legislation.gov.uk/wsi/2012/1187/article/2/made).
  The first list names 30 April 2012. The second list starts with a remaining-purposes qualification and
  gives no independent date in either language. Both explanatory notes support the same day. The model
  reserves the second list. Article 3 preserves certain earlier claims. Its [English text](https://www.legislation.gov.uk/wsi/2012/1187/article/3/made)
  reads “1 April 2012” and the [Welsh CLML](https://www.legislation.gov.uk/wsi/2012/1187/article/3/made/welsh)
  reads “1 Ebrill 1 2012”. This is a publication discrepancy. The model draws no conclusion on the saving.
  The original section 178 limits each early start of section 176(2) to specific Schedule 4 Parts.
- [Housing](https://www.legislation.gov.uk/wsi/2011/2475/made).
  The two lists reuse XML identifiers. Document order, chapter numbers and the two languages distinguish
  articles 2 and 3. Consultation and other limited starts do not supply whole days. The two appointments of
  section 88 each concern only the specified Schedule paragraphs. These orders apply in relation to Wales.
- [Education](https://www.legislation.gov.uk/mwa/2011/7/section/33/enacted).
  Both languages of [Order 2656](https://www.legislation.gov.uk/wsi/2012/2656/made) and
  [Order 2090](https://www.legislation.gov.uk/wsi/2013/2090/made) cite the general section 32 power.
  Section 33 addresses commencement. The model records their dates as qualified without ruling on validity.
  [Order 1066](https://www.legislation.gov.uk/wsi/2014/1066/made) cites section 33 and names sections 10–15
  and 17–21 in relation to Wales. No reviewed order includes section 16.

With the captured XML cache, run `python -m audit.measure_scope_2011 --expect` to recheck the inputs,
regenerate all four files, run the Lean kernel and compare the bundle byte for byte.
