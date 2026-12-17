import UKLaw.Legislation.Bribery2010
open UKLaw UKLaw.Legislation.Bribery2010

example : applicable .established .established = .uk := by decide +kernel
example : applicable .established .ruledOut = .uk := by decide +kernel
example : applicable .established .unverified = .uk := by decide +kernel
example : applicable .ruledOut .established = .organisation := by decide +kernel
example : applicable .ruledOut .ruledOut = .foreign := by decide +kernel
example : applicable .ruledOut .unverified = .unresolved := by decide +kernel
example : applicable .unverified .established = .unresolved := by decide +kernel
example : applicable .unverified .ruledOut = .unresolved := by decide +kernel
example : applicable .unverified .unverified = .unresolved := by decide +kernel
example : associated .established .performs = .established := by decide +kernel
example : associated .established .contraryShown = .ruledOut := by decide +kernel
example : associated .established .noContraryShown = .established := by decide +kernel
example : associated .established .unresolved = .unverified := by decide +kernel
example : associated .ruledOut .performs = .established := by decide +kernel
example : associated .ruledOut .contraryShown = .ruledOut := by decide +kernel
example : associated .ruledOut .noContraryShown = .unverified := by decide +kernel
example : associated .ruledOut .unresolved = .unverified := by decide +kernel
example : associated .unverified .performs = .established := by decide +kernel
example : associated .unverified .contraryShown = .ruledOut := by decide +kernel
example : associated .unverified .noContraryShown = .unverified := by decide +kernel
example : associated .unverified .unresolved = .unverified := by decide +kernel
example : reaches ⟨.ruledOut, .established, .established⟩ = .established := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .established, .established⟩ = .established := by decide +kernel
example : reaches ⟨.ruledOut, .established, .ruledOut⟩ = .ruledOut := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .established, .ruledOut⟩ = .established := by decide +kernel
example : reaches ⟨.ruledOut, .established, .unverified⟩ = .unverified := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .established, .unverified⟩ = .established := by decide +kernel
example : reaches ⟨.ruledOut, .ruledOut, .established⟩ = .ruledOut := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .ruledOut, .established⟩ = .ruledOut := by decide +kernel
example : reaches ⟨.ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut := by decide +kernel
example : reaches ⟨.ruledOut, .ruledOut, .unverified⟩ = .ruledOut := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .ruledOut, .unverified⟩ = .ruledOut := by decide +kernel
example : reaches ⟨.ruledOut, .unverified, .established⟩ = .unverified := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .unverified, .established⟩ = .unverified := by decide +kernel
example : reaches ⟨.ruledOut, .unverified, .ruledOut⟩ = .ruledOut := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .unverified, .ruledOut⟩ = .unverified := by decide +kernel
example : reaches ⟨.ruledOut, .unverified, .unverified⟩ = .unverified := by decide +kernel
example : reachesForPrevention ⟨.ruledOut, .unverified, .unverified⟩ = .unverified := by decide +kernel
private def work : FunctionFacts := ⟨.ruledOut, .established, .ruledOut, .ruledOut,
    .established, .ruledOut, .ruledOut⟩
private def offer : Offer := ⟨.established, .ruledOut, .ruledOut, .established,
    .established, .ruledOut, .ruledOut, .established, .ruledOut⟩
private def official : Official := ⟨.established, .ruledOut, .ruledOut, .ruledOut,
    .unverified, .unverified, .ruledOut, .established, .ruledOut, .established, .established⟩
private def receiver : Receiving := ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut,
    .established, .established, .ruledOut, .established, .unverified, .ruledOut, .ruledOut, .ruledOut⟩
private def abroad : Place := ⟨.ruledOut, .established, .ruledOut⟩
private def organisationFacts : CompanyCase := ⟨.foreignPartnership, .established, .established,
    .established, .noContraryShown, fromOffer offer official abroad .ruledOut .ruledOut,
    .ruledOut, .established, .ruledOut⟩

example : improper work ⟨.ruledOut, .established, .established, .established, .established⟩ = .established := by decide +kernel
example : improper work ⟨.ruledOut, .established, .ruledOut, .established, .established⟩ = .ruledOut := by decide +kernel
example : improper work ⟨.ruledOut, .established, .unverified, .established, .established⟩ = .unverified := by decide +kernel
example : sectionOne offer = .established := by decide +kernel
example : caseTwo offer = .ruledOut := by decide +kernel
example : sectionOne {offer with intendsInducement := .ruledOut, knowsOrBelievesAcceptanceImproper := .established} = .established := by decide +kernel
example : sectionSix offer official = .established := by decide +kernel
example : sectionSix offer {official with foreignWrittenLawPermitsOrRequiresInfluence := .established} = .ruledOut := by decide +kernel
example : sectionTwo receiver = .established := by decide +kernel
example : caseSix {receiver with performedByAnotherWithRequestAssentOrAcquiescence := .ruledOut} = .ruledOut := by decide +kernel
example : caseThree {receiver with requestsAgreesOrAcceptsAdvantage := .established, intendsConsequentImproperPerformance := .established} = .established := by decide +kernel
example : caseThree receiver = .ruledOut := by decide +kernel
example : caseFour {receiver with requestsAgreesOrAcceptsAdvantage := .established, receiptStepItselfImproper := .established} = .established := by decide +kernel
example : caseFour receiver = .ruledOut := by decide +kernel
example : caseFive {receiver with requestsAgreesOrAcceptsAdvantage := .established, asRewardForImproperPerformance := .established} = .established := by decide +kernel
example : caseFive receiver = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .established, adequateProceduresProved := .established} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .established, adequateProceduresProved := .ruledOut} = .established := by decide +kernel
example : prevention {organisationFacts with businessInUK := .established, adequateProceduresProved := .unverified} = .unverified := by decide +kernel
example : prevention {organisationFacts with businessInUK := .ruledOut, adequateProceduresProved := .established} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .ruledOut, adequateProceduresProved := .ruledOut} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .ruledOut, adequateProceduresProved := .unverified} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .unverified, adequateProceduresProved := .established} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with businessInUK := .unverified, adequateProceduresProved := .ruledOut} = .unverified := by decide +kernel
example : prevention {organisationFacts with businessInUK := .unverified, adequateProceduresProved := .unverified} = .unverified := by decide +kernel
example : prevention {organisationFacts with services := .contraryShown} = .ruledOut := by decide +kernel
example : prevention {organisationFacts with intendsBusinessAdvantageForC := .ruledOut} = .ruledOut := by decide +kernel
example : savedEarlier [⟨2011, 7, 1, by decide⟩] = false := by decide +kernel
example : savedEarlier [⟨2011, 7, 1, by decide⟩, ⟨2011, 6, 30, by decide⟩] = true := by decide +kernel
