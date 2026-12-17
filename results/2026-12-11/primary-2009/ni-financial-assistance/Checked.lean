import UKLaw.Legislation.NorthernIrelandFinancialAssistance2009

open UKLaw.Legislation.NorthernIrelandFinancialAssistance2009
open UKLaw
open Std.Time

private def yes := Finding.established
private def no := Finding.ruledOut
private def unknown := Finding.unverified
private def ordinary (_ : PlainDate) := no
private def office : Authority := ⟨.absent, yes, unknown⟩
private def named : Authority := ⟨.designated yes yes yes, no, yes⟩
private def factual : Determination := ⟨yes, yes, yes, yes, yes, yes, no, no, yes⟩
private def tests : Proposal := ⟨.exceptional, factual, named, yes, yes, no, no, yes, [], unknown⟩
private def needs : Proposal := { tests with route := .objectiveNeed }
private def publicDept : Body := ⟨yes, no, ⟨no, no, unknown⟩, no, no⟩
private def skipped : FunctionAssignment := ⟨publicDept, yes, no⟩
private def turnover : Undertaker := ⟨no, yes, unknown⟩
private def proposal (p : Proposal) := mayMake p ⟨2024, 12, 17, by decide⟩ ⟨2025, 2, 10, by decide⟩ yes ordinary 5

example : assent = ⟨2009, 2, 4, by decide +kernel⟩ := by decide +kernel
example : operation = ⟨2009, 2, 5, by decide +kernel⟩ := by decide +kernel
example : limitedPlanning = ⟨2015, 2, 13, by decide +kernel⟩ := by decide +kernel
example : generalPlanning = ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
example : renamed = ⟨2016, 5, 8, by decide +kernel⟩ := by decide +kernel
example : inScope assent = false ∧ inScope operation = true := by decide +kernel
example : nameOn operation = some .firstAndDeputy ∧ nameOn renamed = some .executiveOffice := by decide +kernel
example : undertaker operation turnover = no ∧ undertaker limitedPlanning turnover = unknown := by decide +kernel
example : undertaker limitedPlanning { turnover with limitedPurposeApplies := yes } = yes := by decide +kernel
example : undertaker generalPlanning turnover = yes := by decide +kernel
example : publicBody reviewed { publicDept with niDepartment := no, whollyOrMainlyPublic := yes } = no := by decide +kernel
example : publicBody reviewed { publicDept with niDepartment := no, whollyOrMainlyPublic := yes, prescribedByOffice := yes } = yes := by decide +kernel
example : months .exceptional = 3 := by decide +kernel
example : months .objectiveNeed = 6 := by decide +kernel
example : proposal tests = yes ∧ proposal needs = no := by decide +kernel
example : proposal { needs with draftLaid := yes, draftApproved := yes } = yes := by decide +kernel
example : proposal { needs with draftApproved := yes } = no := by decide +kernel
example : proposal { needs with draftLaid := yes, draftApproved := unknown } = unknown := by decide +kernel
example : proposal { tests with findings := { factual with joint := no } } = no := by decide +kernel
example : proposal { tests with findings := { factual with written := no } } = no := by decide +kernel
example : proposal { tests with findings := { factual with schemeAppropriate := no } } = no := by decide +kernel
example : proposal { tests with findings := { factual with exceptionalCircumstances := no } } = no := by decide +kernel
example : proposal { tests with findings := { factual with desirableToPreventControlOrMitigate := no } } = no := by decide +kernel
example : determined .objectiveNeed { factual with likelyToBeUnsatisfactory := no } = no := by decide +kernel
example : determined .objectiveNeed { factual with likelyToBeUnsatisfactory := no, noArrangements := yes } = yes := by decide +kernel
example : proposal { tests with authority := office } = yes := by decide +kernel
example : proposal { tests with authority := { office with makerIsOffice := no } } = no := by decide +kernel
example : proposal { tests with authority := { named with approvalByOffice := no } } = no := by decide +kernel
example : proposal { tests with authority := ⟨.unresolved, yes, yes⟩ } = unknown := by decide +kernel
example : proposal { tests with authority := ⟨.designated yes unknown yes, no, yes⟩ } = unknown := by decide +kernel
example : proposal { tests with assignments := [skipped] } = no := by decide +kernel
example : proposal { tests with assignments := [{ skipped with differentFromMaker := no }] } = yes := by decide +kernel
example : proposal { tests with assignmentsComplete := no } = unknown := by decide +kernel
example : proposal { tests with forStatutoryPurpose := no } = no := by decide +kernel
example : proposal { tests with byRegulations := no } = no := by decide +kernel
example : proposal { tests with anotherPowerExists := yes } = yes := by decide +kernel
example : annulment .exceptional yes reviewed operation = .priorActsProtected := by decide +kernel
example : annulment .exceptional yes operation reviewed = .voidFromResolution := by decide +kernel
example : annulment .objectiveNeed yes operation reviewed = .otherRoute := by decide +kernel
example : annulment .exceptional yes reviewed reviewed = .unverified := by decide +kernel
example : savedBasis ⟨yes, yes, no, yes⟩ = yes ∧ savedBasis ⟨yes, no, no, yes⟩ = no := by decide +kernel
example : savedBasis ⟨no, no, yes, yes⟩ = yes ∧ savedBasis ⟨no, no, yes, unknown⟩ = unknown := by decide +kernel
example : expiry operation none yes = none := by decide +kernel
example : expiry ⟨2023, 11, 30, by decide⟩ (some 3) yes = some ⟨2024, 3, 1, by decide⟩ := by decide +kernel
-- nisr/2025/23 tests the date of making, independently of commencement.
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 2, 10, by decide +kernel⟩ .exceptional yes (fun _ => unknown) 0 = yes := by decide +kernel
example : nameOn ⟨2025, 2, 10, by decide +kernel⟩ = some .executiveOffice := by decide +kernel
-- nisr/2025/45 tests the date of making, independently of commencement.
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 3, 7, by decide +kernel⟩ .exceptional yes (fun _ => unknown) 0 = yes := by decide +kernel
example : nameOn ⟨2025, 3, 7, by decide +kernel⟩ = some .executiveOffice := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2024, 12, 17, by decide +kernel⟩ .exceptional yes ordinary 4 = no := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2024, 12, 18, by decide +kernel⟩ .exceptional yes ordinary 4 = yes := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 3, 17, by decide +kernel⟩ .exceptional yes ordinary 4 = yes := by decide +kernel
example : inTime ⟨2024, 12, 19, by decide +kernel⟩ ⟨2025, 3, 20, by decide +kernel⟩ .exceptional yes ordinary 4 = no := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 3, 18, by decide +kernel⟩ .exceptional yes (fun _ => unknown) 4 = unknown := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 3, 18, by decide +kernel⟩ .exceptional yes (fun d => if d.day.val = 17 then yes else no) 4 = yes := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 6, 17, by decide +kernel⟩ .objectiveNeed yes ordinary 4 = yes := by decide +kernel
example : inTime ⟨2024, 12, 17, by decide +kernel⟩ ⟨2025, 6, 18, by decide +kernel⟩ .objectiveNeed yes ordinary 4 = no := by decide +kernel
example : inTime ⟨2023, 11, 30, by decide +kernel⟩ ⟨2024, 2, 29, by decide +kernel⟩ .exceptional yes ordinary 4 = yes := by decide +kernel
example : inTime ⟨2023, 11, 30, by decide +kernel⟩ ⟨2024, 3, 1, by decide +kernel⟩ .exceptional yes ordinary 4 = no := by decide +kernel
example : inTime ⟨2024, 12, 16, by decide +kernel⟩ ⟨2025, 3, 17, by decide +kernel⟩ .exceptional yes ordinary 4 = yes := by decide +kernel
example : inTime ⟨2024, 12, 16, by decide +kernel⟩ ⟨2025, 3, 17, by decide +kernel⟩ .exceptional yes ordinary 1 = unknown := by decide +kernel
example : inTime ⟨2009, 2, 4, by decide +kernel⟩ ⟨2009, 2, 6, by decide +kernel⟩ .exceptional yes ordinary 4 = unknown := by decide +kernel
example : april = ⟨2025, 4, 11, by decide +kernel⟩ := by decide +kernel
example : june = ⟨2025, 6, 30, by decide +kernel⟩ := by decide +kernel
example : delayed juneClaim .enforceAprilApplication = no ∧ delayed juneClaim .paragraphSixAlone = yes := by decide +kernel
example : delayed { juneClaim with received := june.addDays 1 } .paragraphSixAlone = no := by decide +kernel
example : delayed { juneClaim with firstApplication := april } .paragraphSixAlone = unknown := by decide +kernel
example : delayed { juneClaim with otherwiseEligible := unknown } .paragraphSixAlone = unknown := by decide +kernel
example : replacePlace ["c", "able", "to", "demonstrate", "a", "genuine", "and", "sufficient", "link", "to", "the", "United", "Kingdom", "."] ["United", "Kingdom"] ["Northern", "Ireland", ",", "with", "an", "applicable", "Northern", "Ireland", "postal", "address", "as", "determined", "by", "official", "government", "pension", "records", ";", "and"] 11 = some ["c", "able", "to", "demonstrate", "a", "genuine", "and", "sufficient", "link", "to", "the", "Northern", "Ireland", ",", "with", "an", "applicable", "Northern", "Ireland", "postal", "address", "as", "determined", "by", "official", "government", "pension", "records", ";", "and", "."] := by decide +kernel
