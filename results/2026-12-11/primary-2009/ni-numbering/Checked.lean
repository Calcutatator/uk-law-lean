import UKLaw.Legislation.NorthernIrelandNumbering2009

open UKLaw.Legislation.NorthernIrelandNumbering2009

private def printRows : List Instruction := [⟨8, 17⟩, ⟨9, 18⟩, ⟨9, 19⟩, ⟨10, 21⟩]
example : printRows = window := by decide +kernel
example : uniqueTarget printRows 9 = none := by decide +kernel
example : candidates printRows 9 = [18, 19] := by decide +kernel
private def originalRows : List Instruction := [⟨8, 17⟩, ⟨9, 18⟩, ⟨9, 19⟩, ⟨10, 21⟩]
example : originalRows = window := by decide +kernel
example : uniqueTarget originalRows 9 = none := by decide +kernel
example : candidates originalRows 9 = [18, 19] := by decide +kernel
private def on_appointmentRows : List Instruction := [⟨8, 17⟩, ⟨9, 18⟩, ⟨9, 19⟩, ⟨10, 21⟩]
example : on_appointmentRows = window := by decide +kernel
example : uniqueTarget on_appointmentRows 9 = none := by decide +kernel
example : candidates on_appointmentRows 9 = [18, 19] := by decide +kernel
private def datedRows : List Instruction := [⟨8, 17⟩, ⟨9, 18⟩, ⟨9, 19⟩, ⟨10, 21⟩]
example : datedRows = window := by decide +kernel
example : uniqueTarget datedRows 9 = none := by decide +kernel
example : candidates datedRows 9 = [18, 19] := by decide +kernel
private def siblings : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]
example : siblings.length = 51 ∧ siblings.count 9 = 2 := by decide +kernel
example : siblings.eraseDups.length = 50 := by decide +kernel
example : uniqueTarget window 8 = some 17 ∧ uniqueTarget window 10 = some 21 := by decide +kernel
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
example : transfer = ⟨2022, 4, 1, by decide +kernel⟩ := by decide +kernel
example : reviewed = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel
-- art. 18(1), Sch. 6 para. 3(9)(a)
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(3), Sch. 6 para. 3(9)(b)
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(4), Sch. 6 para. 3(9)(c)
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(5), Sch. 6 para. 3(9)(c)
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(6), Sch. 6 para. 3(9)(d)
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(6)(a), Sch. 1 para. 11
example : transfer = ⟨2022, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 18(6)(b), Sch. 1 para. 11
example : transfer = ⟨2022, 4, 1, by decide +kernel⟩ := by decide +kernel
-- art. 19, Sch. 6 para. 3(9) Sch. 7
example : appointed = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
example : (atDay ⟨2009, 3, 31, by decide +kernel⟩).map TextState.schemes = some [.servicesBoard] := by decide +kernel
example : (atDay ⟨2009, 3, 31, by decide +kernel⟩).map TextState.jointCommitteeArticle = some true := by decide +kernel
example : (atDay ⟨2009, 4, 1, by decide +kernel⟩).map TextState.schemes = some [.regionalBoard, .localCommissioningGroup, .regionalAgency] := by decide +kernel
example : (atDay ⟨2009, 4, 1, by decide +kernel⟩).map TextState.jointCommitteeArticle = some false := by decide +kernel
example : (atDay ⟨2022, 3, 31, by decide +kernel⟩).map TextState.schemes = some [.regionalBoard, .localCommissioningGroup, .regionalAgency] := by decide +kernel
example : (atDay ⟨2022, 4, 1, by decide +kernel⟩).map TextState.schemes = some [.regionalAgency] := by decide +kernel
example : (atDay ⟨2026, 12, 11, by decide +kernel⟩).map TextState.schemes = some [.regionalAgency] := by decide +kernel
example : (atDay ⟨2026, 12, 11, by decide +kernel⟩).map TextState.jointCommitteeArticle = some false := by decide +kernel
example : atDay ⟨2009, 3, 30, by decide +kernel⟩ = none := by decide +kernel
example : atDay ⟨2026, 12, 12, by decide +kernel⟩ = none := by decide +kernel
example : required appointed .regionalBoard .initial .unverified = .established := by decide +kernel
example : required appointed .servicesBoard .initial .unverified = .ruledOut := by decide +kernel
example : required appointed .localCommissioningGroup .initial .unverified = .established := by decide +kernel
example : required transfer .regionalBoard .initial .unverified = .ruledOut := by decide +kernel
example : required transfer .localCommissioningGroup .initial .unverified = .ruledOut := by decide +kernel
example : required reviewed .regionalAgency .initial .unverified = .established := by decide +kernel
example : required reviewed .regionalAgency .replacement .ruledOut = .ruledOut := by decide +kernel
example : required reviewed .regionalAgency .replacement .unverified = .unverified := by decide +kernel
example : required reviewed .regionalAgency .replacement .established = .established := by decide +kernel
example : mayMake reviewed .regionalAgency .replacement .established .established = .established := by decide +kernel
example : mayMake reviewed .regionalAgency .replacement .established .unverified = .unverified := by decide +kernel
example : mayMake reviewed .regionalAgency .replacement .ruledOut .established = .ruledOut := by decide +kernel
example : mayMake reviewed .localCommissioningGroup .initial .established .established = .ruledOut := by decide +kernel
