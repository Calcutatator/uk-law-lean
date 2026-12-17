import UKLaw.Legislation.WelshTiming2010

open UKLaw UKLaw.Legislation
open UKLaw.Legislation.WelshTiming2010
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def evidence : RemunerationBoard2010.Notice :=
  ⟨⟨2010, 9, 23, by decide +kernel⟩, .established, .established, .established, .established⟩


-- mwa/2010/1
private def approved1 : Std.Time.PlainDate := ⟨2010, 2, 10, by decide +kernel⟩
example : roots .children = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19, .sec 20, .sec 21, .sec 22, .sec 23, .sec 24, .sec 25, .sec 26, .sec 27, .sec 28, .sec 29, .sec 30, .sec 31, .sec 32, .sec 33, .sec 34, .sec 35, .sec 36, .sec 37, .sec 38, .sec 39, .sec 40, .sec 41, .sec 42, .sec 43, .sec 44, .sec 45, .sec 46, .sec 47, .sec 48, .sec 49, .sec 50, .sec 51, .sec 52, .sec 53, .sec 54, .sec 55, .sec 56, .sec 57, .sec 58, .sec 59, .sec 60, .sec 61, .sec 62, .sec 63, .sec 64, .sec 65, .sec 66, .sec 67, .sec 68, .sec 69, .sec 70, .sec 71, .sec 72, .sec 73, .sec 74, .sec 75, .sec 76, .schedule 1, .schedule 2, .para 1 19, .para 1 20] := by decide +kernel
example : 
  wholeStart .children (.sec 1) approved1 none .established = some ⟨2010, 4, 10, by decide +kernel⟩ ∧
  clock .children (.sec 1) .established = .afterTwoMonths ∧
  wholeStart .children (.sec 2) approved1 none .established = none ∧
  wholeStart .children (.sec 3) approved1 none .established = some ⟨2010, 4, 10, by decide +kernel⟩ ∧
  clock .children (.sec 3) .established = .afterTwoMonths ∧
  wholeStart .children (.sec 4) approved1 none .established = none ∧
  wholeStart .children (.sec 5) approved1 none .established = none ∧
  wholeStart .children (.sec 6) approved1 none .established = none ∧
  wholeStart .children (.sec 7) approved1 none .established = none ∧
  wholeStart .children (.sec 8) approved1 none .established = none ∧
  wholeStart .children (.sec 9) approved1 none .established = none ∧
  wholeStart .children (.sec 10) approved1 none .established = none ∧
  wholeStart .children (.sec 11) approved1 none .established = none ∧
  wholeStart .children (.sec 12) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 13) approved1 none .established = none ∧
  wholeStart .children (.sec 14) approved1 none .established = none ∧
  wholeStart .children (.sec 15) approved1 none .established = none ∧
  wholeStart .children (.sec 16) approved1 none .established = none ∧
  wholeStart .children (.sec 17) approved1 none .established = none ∧
  wholeStart .children (.sec 18) approved1 none .established = none ∧
  wholeStart .children (.sec 19) approved1 none .established = none ∧
  wholeStart .children (.sec 20) approved1 none .established = none ∧
  wholeStart .children (.sec 21) approved1 none .established = none ∧
  wholeStart .children (.sec 22) approved1 none .established = none ∧
  wholeStart .children (.sec 23) approved1 none .established = none ∧
  wholeStart .children (.sec 24) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 25) approved1 none .established = none ∧
  wholeStart .children (.sec 26) approved1 none .established = none ∧
  wholeStart .children (.sec 27) approved1 none .established = none ∧
  wholeStart .children (.sec 28) approved1 none .established = none ∧
  wholeStart .children (.sec 29) approved1 none .established = none ∧
  wholeStart .children (.sec 30) approved1 none .established = none ∧
  wholeStart .children (.sec 31) approved1 none .established = none ∧
  wholeStart .children (.sec 32) approved1 none .established = none ∧
  wholeStart .children (.sec 33) approved1 none .established = none ∧
  wholeStart .children (.sec 34) approved1 none .established = none ∧
  wholeStart .children (.sec 35) approved1 none .established = none ∧
  wholeStart .children (.sec 36) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 37) approved1 none .established = none ∧
  wholeStart .children (.sec 38) approved1 none .established = none ∧
  wholeStart .children (.sec 39) approved1 none .established = none ∧
  wholeStart .children (.sec 40) approved1 none .established = none ∧
  wholeStart .children (.sec 41) approved1 none .established = none ∧
  wholeStart .children (.sec 42) approved1 none .established = none ∧
  wholeStart .children (.sec 43) approved1 none .established = none ∧
  wholeStart .children (.sec 44) approved1 none .established = none ∧
  wholeStart .children (.sec 45) approved1 none .established = none ∧
  wholeStart .children (.sec 46) approved1 none .established = none ∧
  wholeStart .children (.sec 47) approved1 none .established = none ∧
  wholeStart .children (.sec 48) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 49) approved1 none .established = none ∧
  wholeStart .children (.sec 50) approved1 none .established = none ∧
  wholeStart .children (.sec 51) approved1 none .established = none ∧
  wholeStart .children (.sec 52) approved1 none .established = none ∧
  wholeStart .children (.sec 53) approved1 none .established = none ∧
  wholeStart .children (.sec 54) approved1 none .established = none ∧
  wholeStart .children (.sec 55) approved1 none .established = none ∧
  wholeStart .children (.sec 56) approved1 none .established = none ∧
  wholeStart .children (.sec 57) approved1 none .established = none ∧
  wholeStart .children (.sec 58) approved1 none .established = none ∧
  wholeStart .children (.sec 59) approved1 none .established = none ∧
  wholeStart .children (.sec 60) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 61) approved1 none .established = none ∧
  wholeStart .children (.sec 62) approved1 none .established = none ∧
  wholeStart .children (.sec 63) approved1 none .established = none ∧
  wholeStart .children (.sec 64) approved1 none .established = none ∧
  wholeStart .children (.sec 65) approved1 none .established = none ∧
  wholeStart .children (.sec 66) approved1 none .established = none ∧
  wholeStart .children (.sec 67) approved1 none .established = none ∧
  wholeStart .children (.sec 68) approved1 none .established = none ∧
  wholeStart .children (.sec 69) approved1 none .established = none ∧
  wholeStart .children (.sec 70) approved1 none .established = none ∧
  wholeStart .children (.sec 71) approved1 none .established = none ∧
  wholeStart .children (.sec 72) approved1 none .established = none := by decide +kernel
example : 
  wholeStart .children (.sec 73) approved1 none .established = none ∧
  wholeStart .children (.sec 74) approved1 none .established = some ⟨2010, 4, 10, by decide +kernel⟩ ∧
  clock .children (.sec 74) .established = .afterTwoMonths ∧
  wholeStart .children (.sec 75) approved1 none .established = some ⟨2010, 4, 10, by decide +kernel⟩ ∧
  clock .children (.sec 75) .established = .afterTwoMonths ∧
  wholeStart .children (.sec 76) approved1 none .established = some ⟨2010, 4, 10, by decide +kernel⟩ ∧
  clock .children (.sec 76) .established = .afterTwoMonths ∧
  wholeStart .children (.schedule 1) approved1 none .established = none ∧
  wholeStart .children (.schedule 2) approved1 none .established = none ∧
  wholeStart .children (.para 1 19) approved1 none .established = some ⟨2010, 2, 10, by decide +kernel⟩ ∧
  clock .children (.para 1 19) .established = .approval ∧
  wholeStart .children (.para 1 20) approved1 none .established = some ⟨2010, 2, 10, by decide +kernel⟩ ∧
  clock .children (.para 1 20) .established = .approval := by decide +kernel

-- mwa/2010/2
private def approved2 : Std.Time.PlainDate := ⟨2010, 3, 17, by decide +kernel⟩
example : roots .socialCare = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19] := by decide +kernel
example : 
  wholeStart .socialCare (.sec 1) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 2) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 3) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 4) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 5) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 6) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 7) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 8) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 9) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 10) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 11) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 12) approved2 none .established = none := by decide +kernel
example : 
  wholeStart .socialCare (.sec 13) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 14) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 15) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 16) approved2 none .established = none ∧
  wholeStart .socialCare (.sec 17) approved2 none .established = some ⟨2010, 5, 17, by decide +kernel⟩ ∧
  clock .socialCare (.sec 17) .established = .afterTwoMonths ∧
  wholeStart .socialCare (.sec 18) approved2 none .established = some ⟨2010, 5, 17, by decide +kernel⟩ ∧
  clock .socialCare (.sec 18) .established = .afterTwoMonths ∧
  wholeStart .socialCare (.sec 19) approved2 none .established = some ⟨2010, 5, 17, by decide +kernel⟩ ∧
  clock .socialCare (.sec 19) .established = .afterTwoMonths := by decide +kernel

-- mwa/2010/3
private def approved3 : Std.Time.PlainDate := ⟨2010, 5, 11, by decide +kernel⟩
example : roots .redMeat = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19, .schedule 1, .schedule 2] := by decide +kernel
example : 
  wholeStart .redMeat (.sec 1) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 2) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 3) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 4) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 5) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 6) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 7) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 8) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 9) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 10) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 11) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 12) approved3 none .established = none := by decide +kernel
example : 
  wholeStart .redMeat (.sec 13) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 14) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 15) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 16) approved3 none .established = none ∧
  wholeStart .redMeat (.sec 17) approved3 none .established = some ⟨2010, 7, 11, by decide +kernel⟩ ∧
  clock .redMeat (.sec 17) .established = .afterTwoMonths ∧
  wholeStart .redMeat (.sec 18) approved3 none .established = some ⟨2010, 7, 11, by decide +kernel⟩ ∧
  clock .redMeat (.sec 18) .established = .afterTwoMonths ∧
  wholeStart .redMeat (.sec 19) approved3 none .established = some ⟨2010, 7, 11, by decide +kernel⟩ ∧
  clock .redMeat (.sec 19) .established = .afterTwoMonths ∧
  wholeStart .redMeat (.schedule 1) approved3 none .established = none ∧
  wholeStart .redMeat (.schedule 2) approved3 none .established = none := by decide +kernel

-- mwa/2010/4
private def approved4 : Std.Time.PlainDate := ⟨2010, 7, 21, by decide +kernel⟩
example : roots .remuneration = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19, .sec 20, .schedule 1, .schedule 2, .schedule 3] := by decide +kernel
example : 
  wholeStart .remuneration (.sec 1) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 1) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 1 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 2) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 2) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 2 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 3) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 3) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 3 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 4) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 4) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 4 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 5) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 5) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 5 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 6) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 6) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 6 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 7) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 7) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 7 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 8) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 8) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 8 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 9) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 9) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 9 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 10) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 10) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 10 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 11) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 11) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 11 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 12) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 12) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 12 = some ⟨2010, 7, 22, by decide +kernel⟩ := by decide +kernel
example : 
  wholeStart .remuneration (.sec 13) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 13) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 13 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 14) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 14) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 14 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 15) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 15) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 15 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 16) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 16) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 16 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 17) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 17) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 17 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 18) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 18) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 18 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 19) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.sec 19) .established = .followingNotice ∧
  RemunerationBoard2010.start approved4 (some evidence) 19 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  wholeStart .remuneration (.sec 20) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.sec 20) .established = .followingApproval ∧
  RemunerationBoard2010.start approved4 (some evidence) 20 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  wholeStart .remuneration (.schedule 1) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.schedule 1) .established = .followingApproval ∧
  wholeStart .remuneration (.schedule 2) approved4 (some evidence) .established = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  clock .remuneration (.schedule 2) .established = .followingApproval ∧
  wholeStart .remuneration (.schedule 3) approved4 (some evidence) .established = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  clock .remuneration (.schedule 3) .established = .followingNotice := by decide +kernel

-- mwa/2010/5
private def approved5 : Std.Time.PlainDate := ⟨2010, 11, 10, by decide +kernel⟩
example : roots .carers = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12] := by decide +kernel
example : 
  wholeStart .carers (.sec 1) approved5 none .established = none ∧
  wholeStart .carers (.sec 2) approved5 none .established = none ∧
  wholeStart .carers (.sec 3) approved5 none .established = none ∧
  wholeStart .carers (.sec 4) approved5 none .established = none ∧
  wholeStart .carers (.sec 5) approved5 none .established = none ∧
  wholeStart .carers (.sec 6) approved5 none .established = none ∧
  wholeStart .carers (.sec 7) approved5 none .established = none ∧
  wholeStart .carers (.sec 8) approved5 none .established = none ∧
  wholeStart .carers (.sec 9) approved5 none .established = none ∧
  wholeStart .carers (.sec 10) approved5 none .established = none ∧
  wholeStart .carers (.sec 11) approved5 none .established = none ∧
  wholeStart .carers (.sec 12) approved5 none .established = none := by decide +kernel

-- mwa/2010/6
private def approved6 : Std.Time.PlainDate := ⟨2010, 12, 15, by decide +kernel⟩
example : roots .playingFields = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5] := by decide +kernel
example : 
  wholeStart .playingFields (.sec 1) approved6 none .established = some ⟨2010, 12, 15, by decide +kernel⟩ ∧
  clock .playingFields (.sec 1) .established = .approval ∧
  wholeStart .playingFields (.sec 2) approved6 none .established = some ⟨2010, 12, 15, by decide +kernel⟩ ∧
  clock .playingFields (.sec 2) .established = .approval ∧
  wholeStart .playingFields (.sec 3) approved6 none .established = some ⟨2010, 12, 15, by decide +kernel⟩ ∧
  clock .playingFields (.sec 3) .established = .approval ∧
  wholeStart .playingFields (.sec 4) approved6 none .established = some ⟨2010, 12, 15, by decide +kernel⟩ ∧
  clock .playingFields (.sec 4) .established = .approval ∧
  wholeStart .playingFields (.sec 5) approved6 none .established = some ⟨2010, 12, 15, by decide +kernel⟩ ∧
  clock .playingFields (.sec 5) .established = .approval := by decide +kernel

-- mwa/2010/7
private def approved7 : Std.Time.PlainDate := ⟨2010, 12, 15, by decide +kernel⟩
example : roots .mentalHealth = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19, .sec 20, .sec 21, .sec 22, .sec 23, .sec 24, .sec 25, .sec 26, .sec 27, .sec 28, .sec 29, .sec 30, .sec 31, .sec 32, .sec 33, .sec 34, .sec 35, .sec 36, .sec 37, .sec 38, .sec 39, .sec 40, .sec 41, .sec 42, .sec 43, .sec 44, .sec 45, .sec 46, .sec 47, .sec 48, .sec 49, .sec 50, .sec 51, .sec 52, .sec 53, .sec 54, .sec 55, .sec 56, .schedule 1, .schedule 2, .sub 53 1, .sub 53 2, .sub 53 3, .sub 53 4] := by decide +kernel
example : 
  wholeStart .mentalHealth (.sec 1) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 2) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 3) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 4) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 5) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 6) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 7) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 8) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 9) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 10) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 11) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 12) approved7 none .established = none := by decide +kernel
example : 
  wholeStart .mentalHealth (.sec 13) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 14) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 15) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 16) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 17) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 18) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 19) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 20) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 21) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 22) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 23) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 24) approved7 none .established = none := by decide +kernel
example : 
  wholeStart .mentalHealth (.sec 25) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 26) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 27) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 28) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 29) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 30) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 31) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 32) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 33) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 34) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 35) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 36) approved7 none .established = none := by decide +kernel
example : 
  wholeStart .mentalHealth (.sec 37) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 38) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 39) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 40) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 41) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 42) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 43) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 44) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 45) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 46) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 47) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 48) approved7 none .established = none := by decide +kernel
example : 
  wholeStart .mentalHealth (.sec 49) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 49) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sec 50) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 50) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sec 51) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 51) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sec 52) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 52) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sec 53) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 54) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sec 55) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 55) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sec 56) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sec 56) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.schedule 1) approved7 none .established = none ∧
  wholeStart .mentalHealth (.schedule 2) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sub 53 1) approved7 none .established = none ∧
  wholeStart .mentalHealth (.sub 53 2) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sub 53 2) .established = .afterTwoMonths := by decide +kernel
example : 
  wholeStart .mentalHealth (.sub 53 3) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sub 53 3) .established = .afterTwoMonths ∧
  wholeStart .mentalHealth (.sub 53 4) approved7 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .mentalHealth (.sub 53 4) .established = .afterTwoMonths := by decide +kernel

-- mwa/2010/8
private def approved8 : Std.Time.PlainDate := ⟨2010, 12, 15, by decide +kernel⟩
example : roots .waste = [.sec 1, .sec 2, .sec 3, .sec 4, .sec 5, .sec 6, .sec 7, .sec 8, .sec 9, .sec 10, .sec 11, .sec 12, .sec 13, .sec 14, .sec 15, .sec 16, .sec 17, .sec 18, .sec 19, .sec 20, .sec 21, .sec 22, .schedule 0] := by decide +kernel
example : 
  wholeStart .waste (.sec 1) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 1) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 2) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 2) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 3) approved8 none .established = none ∧
  wholeStart .waste (.sec 4) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 4) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 5) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 5) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 6) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 6) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 7) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 7) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 8) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 8) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 9) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 9) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 10) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 10) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 11) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 11) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 12) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 12) .established = .afterTwoMonths := by decide +kernel
example : 
  wholeStart .waste (.sec 13) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 13) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 14) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 14) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 15) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 15) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 16) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 16) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 17) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 17) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 18) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 18) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 19) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 19) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 20) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 20) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 21) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 21) .established = .afterTwoMonths ∧
  wholeStart .waste (.sec 22) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.sec 22) .established = .afterTwoMonths ∧
  wholeStart .waste (.schedule 0) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ ∧
  clock .waste (.schedule 0) .established = .afterTwoMonths := by decide +kernel
example : childrenSectionTwo approved1 .established = some ⟨2010, 4, 10, by decide +kernel⟩ := by decide +kernel
example : mentalHealthPower approved7 .established = some ⟨2011, 2, 15, by decide +kernel⟩ := by decide +kernel
example : childrenSectionTwo approved1 .unverified = none := by decide +kernel
example : mentalHealthPower approved7 .unverified = none := by decide +kernel
example : childrenSectionTwo approved1 .ruledOut = none := by decide +kernel
example : mentalHealthPower approved7 .ruledOut = none := by decide +kernel
example : wholeStart .children (.sec 72) approved1 none .established = none := by decide +kernel
example : wholeStart .remuneration (.schedule 3) approved4 none .established = none := by decide +kernel
example : wholeStart .remuneration (.schedule 3) approved4 (some {evidence with chairAndFourOthersNamed := .unverified}) .established = none := by decide +kernel
example : wholeStart .carers (.sec 11) approved5 none .established = none := by decide +kernel
example : wholeStart .waste (.sec 3) approved8 none .established = none := by decide +kernel
example : wholeStart .waste (.sec 9) approved8 none .established = some ⟨2011, 2, 15, by decide +kernel⟩ := by decide +kernel
example : 63 + 20 + 12 + 171 + 0 + 34 + 51 + 144 = 495 := by decide +kernel
example : 733 + 166 + 220 + 0 + 64 + 0 + 372 + 20 = 1575 := by decide +kernel
example : 796 + 186 + 232 + 171 + 64 + 34 + 423 + 164 = 2070 := by decide +kernel
example : 495 + 1575 = 2070 := by decide +kernel
