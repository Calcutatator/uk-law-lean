import UKLaw.Legislation.NorthernIrelandWaiting

open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandWaiting

private def prior : Links := ⟨12, 13, 14, 13, [12, 12, 12], 14⟩
private def replacement : Links := ⟨11, 12, 13, 13, [12, 12, 12], 14⟩
example : prior.consistent = true ∧ replacement.wrongWaitingReferences = 4 ∧
    replacement.consistent = false ∧ replacement.complete = true ∧
    replacement.exceptionRef = replacement.revocations ∧
    replacement.prohibitionRefs.all (· == replacement.exceptions) = true := by decide +kernel

private def revocationHeadings : List (Nat × Nat) := [(5, 7), (14, 13), (15, 16)]
example : (revocationHeadings.filter (fun pair => pair.1 != pair.2)).length = 3 := by decide +kernel
example : (13 : Nat) ≠ 14 := by decide +kernel

-- nisr/2025/97 art. 5(1)(d)(vi), p. 3
example : codeReference "3A" "Telecommunications Act 2003" = .actMistitled := by decide +kernel
-- nisr/2025/97 art. 6(a)(iv), p. 4
example : codeReference "2" "Telecommunications Act 1984" = .omittedSchedule := by decide +kernel
-- nisr/2025/97 art. 12(1)(d)(vi), p. 6
example : codeReference "2" "Telecommunications Act 1984" = .omittedSchedule := by decide +kernel
-- nisr/2025/116 art. 4(b)(iii), p. 2
example : codeReference "3A" "Communications Act 2003" = .currentDefinition := by decide +kernel
-- nisr/2025/116 art. 5(a)(iv), p. 3
example : codeReference "3A" "Communications Act 2003" = .currentDefinition := by decide +kernel
-- nisr/2026/142 art. 6(1)(d)(vi), p. 3
example : codeReference "3A" "Communications Act 2003" = .currentDefinition := by decide +kernel
-- nisr/2026/142 art. 7(a)(iv), p. 3
example : codeReference "2" "Telecommunications Act 1984" = .omittedSchedule := by decide +kernel
-- nisr/2026/142 art. 13(b)(iv), p. 4
example : codeReference "3A" "Communications Act 2003" = .currentDefinition := by decide +kernel
-- nisr/2026/142 art. 15(1)(d)(vi), p. 5
example : codeReference "3A" "Telecommunications Act 2003" = .actMistitled := by decide +kernel
-- nisr/2025/97 p. 3, note (c)
example : (21 : Nat) = 21 ∧
    (20 : Nat) ≠ 30 ∧
    (20 : Nat) = 20 := by decide +kernel
-- nisr/2025/116 p. 2, note (a)
example : (21 : Nat) = 21 ∧
    (20 : Nat) ≠ 30 ∧
    (20 : Nat) = 20 := by decide +kernel
-- nisr/2026/142 p. 3, note (c)
example : (21 : Nat) = 21 ∧
    (20 : Nat) ≠ 30 ∧
    (20 : Nat) = 20 := by decide +kernel
-- Sch. 2 Pt. 2 item 73 compared with S.R. 2025/130 and S.R. 2025/131.
example : "north" ≠ "south" ∧ "north" = "north" := by decide +kernel
-- S.R. 2025/153 addresses item 1 but also names a part absent from S.R. 2025/116.
example : (1 : Nat) ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24] ∧ (1 : Nat) ∉ [] := by decide +kernel

example : belfastWindow 1 = some ⟨7, [], false⟩ := by decide +kernel
example : belfastWindow 2 = some ⟨7, [], false⟩ := by decide +kernel
example : belfastWindow 13 = some ⟨7, [], false⟩ := by decide +kernel
example : belfastWindow 3 = some ⟨6, [(420, 1140)], false⟩ := by decide +kernel
example : belfastWindow 4 = some ⟨6, [(420, 1140)], false⟩ := by decide +kernel
example : belfastWindow 14 = some ⟨6, [(420, 1140)], false⟩ := by decide +kernel
example : belfastWindow 5 = some ⟨6, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 15 = some ⟨6, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 6 = some ⟨5, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 20 = some ⟨5, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 7 = some ⟨5, [(570, 990)], false⟩ := by decide +kernel
example : belfastWindow 8 = some ⟨5, [(510, 570), (810, 930)], true⟩ := by decide +kernel
example : belfastWindow 9 = some ⟨6, [(600, 900)], false⟩ := by decide +kernel
example : belfastWindow 10 = some ⟨5, [(510, 1080)], false⟩ := by decide +kernel
example : belfastWindow 11 = some ⟨6, [(480, 990)], false⟩ := by decide +kernel
example : belfastWindow 12 = some ⟨5, [(480, 1110)], false⟩ := by decide +kernel
example : belfastWindow 16 = some ⟨6, [(480, 1110)], false⟩ := by decide +kernel
example : belfastWindow 17 = some ⟨7, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 18 = some ⟨7, [(480, 1080)], false⟩ := by decide +kernel
example : belfastWindow 19 = some ⟨5, [(510, 960)], false⟩ := by decide +kernel
example : belfastWindow 21 = some ⟨5, [(540, 900)], false⟩ := by decide +kernel
example : belfastWindow 22 = some ⟨5, [(510, 990)], false⟩ := by decide +kernel
example : belfastWindow 23 = some ⟨5, [(480, 960)], false⟩ := by decide +kernel
-- nisr/2025/116
example : compare (⟨2025, 7, 18, by decide +kernel⟩ : PlainDate) ⟨2026, 12, 11, by decide +kernel⟩ = .lt := by decide +kernel
example : eligibleForCodeSubstitution ⟨2025, 6, 25, by decide +kernel⟩ ⟨2017, 12, 28, by decide +kernel⟩ .established .ruledOut = .ruledOut := by decide +kernel
-- nisr/2025/97
example : compare (⟨2025, 6, 20, by decide +kernel⟩ : PlainDate) ⟨2026, 12, 11, by decide +kernel⟩ = .lt := by decide +kernel
example : eligibleForCodeSubstitution ⟨2025, 5, 28, by decide +kernel⟩ ⟨2017, 12, 28, by decide +kernel⟩ .established .ruledOut = .ruledOut := by decide +kernel
-- nisr/2026/142
example : compare (⟨2026, 8, 3, by decide +kernel⟩ : PlainDate) ⟨2026, 12, 11, by decide +kernel⟩ = .lt := by decide +kernel
example : eligibleForCodeSubstitution ⟨2026, 7, 8, by decide +kernel⟩ ⟨2017, 12, 28, by decide +kernel⟩ .established .ruledOut = .ruledOut := by decide +kernel
-- nisr/2025/116 and nisr/2025/108
example : (5 : Nat) ≠ 7 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/116 and nisr/2025/88
example : (5 : Nat) ≠ 7 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/116 and nisr/2025/48
example : (5 : Nat) ≠ 7 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/116 and nisr/2024/206
example : (5 : Nat) ≠ 7 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/97 and nisr/2025/89
example : (14 : Nat) ≠ 13 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/97 and nisr/2025/15
example : (14 : Nat) ≠ 13 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/97 and nisr/2024/220
example : (14 : Nat) ≠ 13 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2025/97 and nisr/2024/180
example : (14 : Nat) ≠ 13 ∧
    wholeOrderListed true true true true = .established := by decide +kernel
-- nisr/2026/142 and nisr/2024/9
example : (15 : Nat) ≠ 16 ∧
    wholeOrderListed true false true true = .unverified := by decide +kernel

private def unresolved := exceptionLinked replacement ⟨.unverified, .unverified, .unverified, .unverified⟩ .unverified

private def instant (day : PlainDate) (seconds : Nat) (valid : seconds < 86400) : CivilInstant :=
  ⟨day, ⟨seconds, valid⟩⟩

example : unresolved = .unverified ∧
    waitingRule ⟨2025, 6, 20, by decide +kernel⟩
      (instant ⟨2026, 12, 11, by decide +kernel⟩ 32400 (by decide)) (belfastWindow 8)
      .established .established unresolved = .unverified := by decide +kernel

private def school : Window := ⟨5, [(510, 570), (810, 930)], true⟩
private def august := instant ⟨2026, 8, 31, by decide +kernel⟩ 32400 (by decide)

example : school.covers (instant ⟨2026, 6, 30, by decide +kernel⟩ 32400 (by decide)) = .established ∧
    school.covers (instant ⟨2026, 7, 1, by decide +kernel⟩ 32400 (by decide)) = .ruledOut ∧
    school.covers august = .unverified ∧
    school.coversWithStart august .established = .established ∧
    school.coversWithStart august .ruledOut = .ruledOut ∧
    school.covers (instant ⟨2026, 9, 1, by decide +kernel⟩ 32400 (by decide)) = .established ∧
    school.covers (instant ⟨2026, 9, 1, by decide +kernel⟩ 30600 (by decide)) = .unverified := by decide +kernel

example : loadingHours 13 (instant ⟨2026, 12, 6, by decide +kernel⟩ 32400 (by decide)) = .established ∧
    loadingHours 14 (instant ⟨2026, 12, 6, by decide +kernel⟩ 32400 (by decide)) = .ruledOut ∧
    dungannonWindow 2 = some ⟨6, [(495, 1095)], false⟩ ∧
    dungannonLoadingException 2 .established .established = .established ∧
    dungannonLoadingException 3 .established .established = .ruledOut ∧
    dungannonGeneralException .unverified .established = .unverified := by decide +kernel
