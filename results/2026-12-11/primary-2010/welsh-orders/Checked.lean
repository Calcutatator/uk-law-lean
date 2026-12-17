import UKLaw.Legislation.WelshOrders2010

open UKLaw UKLaw.Legislation
open UKLaw.Legislation.WelshOrders2010
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- wsi/2010/1699
example : parent .firstAreas = .children ∧ instrument .firstAreas = (2010, 1699) := by decide +kernel
example : day ⟨2010, 6, 24, by decide +kernel⟩ .firstAreas = ⟨2010, 9, 1, by decide +kernel⟩ ∧ compare (day ⟨2010, 6, 24, by decide +kernel⟩ .firstAreas) ⟨2010, 6, 24, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2010, 6, 24, by decide +kernel⟩ .firstAreas) = true := by decide +kernel
example : 
  scope .firstAreas (.sec 57) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 57) .established = none ∧
  scope .firstAreas (.sec 58) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 58) .established = none ∧
  scope .firstAreas (.sec 59) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 59) .established = none ∧
  scope .firstAreas (.sec 60) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 60) .established = none ∧
  scope .firstAreas (.sec 61) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 61) .established = none ∧
  scope .firstAreas (.sec 62) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 62) .established = none ∧
  scope .firstAreas (.sec 63) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 63) .established = none ∧
  scope .firstAreas (.sec 64) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 64) .established = none ∧
  scope .firstAreas (.sec 65) = .qualified ∧
  originalStart ⟨2010, 6, 24, by decide +kernel⟩ .children .firstAreas (.sec 65) .established = none := by decide +kernel
-- wsi/2010/2582
example : parent .childCare = .children ∧ instrument .childCare = (2010, 2582) := by decide +kernel
example : day ⟨2010, 10, 20, by decide +kernel⟩ .childCare = ⟨2011, 4, 1, by decide +kernel⟩ ∧ compare (day ⟨2010, 10, 20, by decide +kernel⟩ .childCare) ⟨2010, 10, 20, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2010, 10, 20, by decide +kernel⟩ .childCare) = true := by decide +kernel
example : 
  scope .childCare (.sec 19) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 19) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 20) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 20) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 21) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 21) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 22) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 22) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 23) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 23) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 24) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 24) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 25) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 25) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 26) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 26) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 27) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 27) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 28) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 28) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.sec 29) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 29) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 30) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 30) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 31) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 31) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 32) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 32) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 33) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 33) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 34) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 34) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 35) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 35) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 36) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 36) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 37) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 37) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 38) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 38) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.sec 39) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 39) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 40) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 40) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 41) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 41) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 42) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 42) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 43) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 43) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 44) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 44) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 45) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 45) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 46) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 46) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 47) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 47) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 48) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 48) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.sec 49) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 49) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 50) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 50) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 51) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 51) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 52) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 52) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 53) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 53) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 54) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 54) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 55) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 55) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 56) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 56) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 1) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 1) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 2) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 2) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.para 1 3) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 3) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 4) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 4) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 5) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 5) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 6) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 6) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 7) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 7) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 8) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 8) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 9) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 9) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 10) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 10) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 11) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 11) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 12) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 12) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.para 1 13) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 13) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 14) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 14) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 15) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 15) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 16) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 16) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 17) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 17) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 18) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 18) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 21) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 21) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 22) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 22) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 23) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 23) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 24) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 24) .established = some ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .childCare (.para 1 25) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 25) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 26) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 26) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 27) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 27) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.para 1 28) = .whole ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.para 1 28) .established = some ⟨2011, 4, 1, by decide +kernel⟩ ∧
  scope .childCare (.sec 72) = .qualified ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 72) .established = none ∧
  scope .childCare (.sec 73) = .qualified ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.sec 73) .established = none ∧
  scope .childCare (.schedule 2) = .qualified ∧
  originalStart ⟨2010, 10, 20, by decide +kernel⟩ .children .childCare (.schedule 2) .established = none := by decide +kernel
-- wsi/2010/2994
example : parent .childPoverty = .children ∧ instrument .childPoverty = (2010, 2994) := by decide +kernel
example : day ⟨2010, 12, 15, by decide +kernel⟩ .childPoverty = ⟨2011, 1, 10, by decide +kernel⟩ ∧ compare (day ⟨2010, 12, 15, by decide +kernel⟩ .childPoverty) ⟨2010, 12, 15, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 1, 10, by decide +kernel⟩, ⟨2011, 1, 10, by decide +kernel⟩, ⟨2011, 1, 10, by decide +kernel⟩, ⟨2011, 1, 10, by decide +kernel⟩, ⟨2011, 1, 10, by decide +kernel⟩, ⟨2011, 1, 10, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2010, 12, 15, by decide +kernel⟩ .childPoverty) = true := by decide +kernel
example : 
  scope .childPoverty (.sec 2) = .qualified ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 2) .established = none ∧
  scope .childPoverty (.sec 4) = .whole ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 4) .established = some ⟨2011, 1, 10, by decide +kernel⟩ ∧
  scope .childPoverty (.sec 5) = .whole ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 5) .established = some ⟨2011, 1, 10, by decide +kernel⟩ ∧
  scope .childPoverty (.sec 6) = .whole ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 6) .established = some ⟨2011, 1, 10, by decide +kernel⟩ ∧
  scope .childPoverty (.sec 17) = .whole ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 17) .established = some ⟨2011, 1, 10, by decide +kernel⟩ ∧
  scope .childPoverty (.sec 18) = .whole ∧
  originalStart ⟨2010, 12, 15, by decide +kernel⟩ .children .childPoverty (.sec 18) .established = some ⟨2011, 1, 10, by decide +kernel⟩ := by decide +kernel
-- wsi/2012/191
example : parent .regulationRemainder = .children ∧ instrument .regulationRemainder = (2012, 191) := by decide +kernel
example : day ⟨2012, 1, 26, by decide +kernel⟩ .regulationRemainder = ⟨2012, 1, 27, by decide +kernel⟩ ∧ compare (day ⟨2012, 1, 26, by decide +kernel⟩ .regulationRemainder) ⟨2012, 1, 26, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 1, 27, by decide +kernel⟩, ⟨2012, 1, 27, by decide +kernel⟩, ⟨2012, 1, 27, by decide +kernel⟩, ⟨2012, 1, 27, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 1, 26, by decide +kernel⟩ .regulationRemainder) = true := by decide +kernel
example : parent .cardiffVale = .children ∧ instrument .cardiffVale = (2012, 191) := by decide +kernel
example : day ⟨2012, 1, 26, by decide +kernel⟩ .cardiffVale = ⟨2012, 2, 28, by decide +kernel⟩ ∧ compare (day ⟨2012, 1, 26, by decide +kernel⟩ .cardiffVale) ⟨2012, 1, 26, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩, ⟨2012, 2, 28, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 1, 26, by decide +kernel⟩ .cardiffVale) = true := by decide +kernel
example : parent .west = .children ∧ instrument .west = (2012, 191) := by decide +kernel
example : day ⟨2012, 1, 26, by decide +kernel⟩ .west = ⟨2012, 3, 31, by decide +kernel⟩ ∧ compare (day ⟨2012, 1, 26, by decide +kernel⟩ .west) ⟨2012, 1, 26, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩, ⟨2012, 3, 31, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 1, 26, by decide +kernel⟩ .west) = true := by decide +kernel
example : parent .section12 = .children ∧ instrument .section12 = (2012, 191) := by decide +kernel
example : day ⟨2012, 1, 26, by decide +kernel⟩ .section12 = ⟨2012, 1, 31, by decide +kernel⟩ ∧ compare (day ⟨2012, 1, 26, by decide +kernel⟩ .section12) ⟨2012, 1, 26, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 1, 31, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 1, 26, by decide +kernel⟩ .section12) = true := by decide +kernel
example : 
  scope .regulationRemainder (.sub 58 2) = .remainder ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .regulationRemainder (.sub 58 2) .established = none ∧
  scope .regulationRemainder (.sub 60 1) = .remainder ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .regulationRemainder (.sub 60 1) .established = none ∧
  scope .regulationRemainder (.sub 62 2) = .remainder ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .regulationRemainder (.sub 62 2) .established = none ∧
  scope .regulationRemainder (.sec 63) = .remainder ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .regulationRemainder (.sec 63) .established = none ∧
  scope .cardiffVale (.sec 57) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 57) .established = none ∧
  scope .cardiffVale (.sec 58) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 58) .established = none ∧
  scope .cardiffVale (.sec 59) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 59) .established = none ∧
  scope .cardiffVale (.sec 60) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 60) .established = none ∧
  scope .cardiffVale (.sec 61) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 61) .established = none ∧
  scope .cardiffVale (.sec 62) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 62) .established = none := by decide +kernel
example : 
  scope .cardiffVale (.sec 64) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 64) .established = none ∧
  scope .cardiffVale (.sec 65) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .cardiffVale (.sec 65) .established = none ∧
  scope .west (.sec 57) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 57) .established = none ∧
  scope .west (.sec 58) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 58) .established = none ∧
  scope .west (.sec 59) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 59) .established = none ∧
  scope .west (.sec 60) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 60) .established = none ∧
  scope .west (.sec 61) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 61) .established = none ∧
  scope .west (.sec 62) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 62) .established = none ∧
  scope .west (.sec 64) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 64) .established = none ∧
  scope .west (.sec 65) = .qualified ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .west (.sec 65) .established = none := by decide +kernel
example : 
  scope .section12 (.sec 12) = .whole ∧
  originalStart ⟨2012, 1, 26, by decide +kernel⟩ .children .section12 (.sec 12) .established = some ⟨2012, 1, 31, by decide +kernel⟩ := by decide +kernel
-- wsi/2012/2453
example : parent .playAssessment = .children ∧ instrument .playAssessment = (2012, 2453) := by decide +kernel
example : day ⟨2012, 9, 22, by decide +kernel⟩ .playAssessment = ⟨2012, 11, 1, by decide +kernel⟩ ∧ compare (day ⟨2012, 9, 22, by decide +kernel⟩ .playAssessment) ⟨2012, 9, 22, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 11, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 9, 22, by decide +kernel⟩ .playAssessment) = true := by decide +kernel
example : 
  scope .playAssessment (.sub 11 1) = .whole ∧
  originalStart ⟨2012, 9, 22, by decide +kernel⟩ .children .playAssessment (.sub 11 1) .established = some ⟨2012, 11, 1, by decide +kernel⟩ ∧
  scope .playAssessment (.sub 11 2) = .whole ∧
  originalStart ⟨2012, 9, 22, by decide +kernel⟩ .children .playAssessment (.sub 11 2) .established = some ⟨2012, 11, 1, by decide +kernel⟩ ∧
  scope .playAssessment (.sub 11 5) = .whole ∧
  originalStart ⟨2012, 9, 22, by decide +kernel⟩ .children .playAssessment (.sub 11 5) .established = some ⟨2012, 11, 1, by decide +kernel⟩ ∧
  scope .playAssessment (.sub 11 6) = .whole ∧
  originalStart ⟨2012, 9, 22, by decide +kernel⟩ .children .playAssessment (.sub 11 6) .established = some ⟨2012, 11, 1, by decide +kernel⟩ := by decide +kernel
-- wsi/2013/18
example : parent .swanseaArea = .children ∧ instrument .swanseaArea = (2013, 18) := by decide +kernel
example : day ⟨2013, 1, 10, by decide +kernel⟩ .swanseaArea = ⟨2013, 2, 1, by decide +kernel⟩ ∧ compare (day ⟨2013, 1, 10, by decide +kernel⟩ .swanseaArea) ⟨2013, 1, 10, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩, ⟨2013, 2, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2013, 1, 10, by decide +kernel⟩ .swanseaArea) = true := by decide +kernel
example : 
  scope .swanseaArea (.sec 57) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 57) .established = none ∧
  scope .swanseaArea (.sec 58) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 58) .established = none ∧
  scope .swanseaArea (.sec 59) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 59) .established = none ∧
  scope .swanseaArea (.sec 60) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 60) .established = none ∧
  scope .swanseaArea (.sec 61) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 61) .established = none ∧
  scope .swanseaArea (.sec 62) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 62) .established = none ∧
  scope .swanseaArea (.sec 64) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 64) .established = none ∧
  scope .swanseaArea (.sec 65) = .qualified ∧
  originalStart ⟨2013, 1, 10, by decide +kernel⟩ .children .swanseaArea (.sec 65) .established = none := by decide +kernel
-- wsi/2013/1830
example : parent .julyRemainder = .children ∧ instrument .julyRemainder = (2013, 1830) := by decide +kernel
example : day ⟨2013, 7, 18, by decide +kernel⟩ .julyRemainder = ⟨2013, 7, 19, by decide +kernel⟩ ∧ compare (day ⟨2013, 7, 18, by decide +kernel⟩ .julyRemainder) ⟨2013, 7, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2013, 7, 19, by decide +kernel⟩, ⟨2013, 7, 19, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2013, 7, 18, by decide +kernel⟩ .julyRemainder) = true := by decide +kernel
example : parent .julyAreas = .children ∧ instrument .julyAreas = (2013, 1830) := by decide +kernel
example : day ⟨2013, 7, 18, by decide +kernel⟩ .julyAreas = ⟨2013, 7, 31, by decide +kernel⟩ ∧ compare (day ⟨2013, 7, 18, by decide +kernel⟩ .julyAreas) ⟨2013, 7, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩, ⟨2013, 7, 31, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2013, 7, 18, by decide +kernel⟩ .julyAreas) = true := by decide +kernel
example : 
  scope .julyRemainder (.sub 58 10) = .remainder ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyRemainder (.sub 58 10) .established = none ∧
  scope .julyRemainder (.sub 59 2) = .remainder ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyRemainder (.sub 59 2) .established = none ∧
  scope .julyAreas (.sec 57) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 57) .established = none ∧
  scope .julyAreas (.sec 58) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 58) .established = none ∧
  scope .julyAreas (.sec 59) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 59) .established = none ∧
  scope .julyAreas (.sec 60) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 60) .established = none ∧
  scope .julyAreas (.sec 61) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 61) .established = none ∧
  scope .julyAreas (.sec 62) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 62) .established = none ∧
  scope .julyAreas (.sec 64) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 64) .established = none ∧
  scope .julyAreas (.sec 65) = .qualified ∧
  originalStart ⟨2013, 7, 18, by decide +kernel⟩ .children .julyAreas (.sec 65) .established = none := by decide +kernel
-- wsi/2014/1606
example : parent .guidance = .children ∧ instrument .guidance = (2014, 1606) := by decide +kernel
example : day ⟨2014, 6, 11, by decide +kernel⟩ .guidance = ⟨2014, 6, 30, by decide +kernel⟩ ∧ compare (day ⟨2014, 6, 11, by decide +kernel⟩ .guidance) ⟨2014, 6, 11, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2014, 6, 30, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2014, 6, 11, by decide +kernel⟩ .guidance) = true := by decide +kernel
example : parent .playDuty = .children ∧ instrument .playDuty = (2014, 1606) := by decide +kernel
example : day ⟨2014, 6, 11, by decide +kernel⟩ .playDuty = ⟨2014, 7, 1, by decide +kernel⟩ ∧ compare (day ⟨2014, 6, 11, by decide +kernel⟩ .playDuty) ⟨2014, 6, 11, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2014, 7, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2014, 6, 11, by decide +kernel⟩ .playDuty) = true := by decide +kernel
example : 
  scope .guidance (.sec 70) = .whole ∧
  originalStart ⟨2014, 6, 11, by decide +kernel⟩ .children .guidance (.sec 70) .established = some ⟨2014, 6, 30, by decide +kernel⟩ ∧
  scope .playDuty (.sub 11 3) = .whole ∧
  originalStart ⟨2014, 6, 11, by decide +kernel⟩ .children .playDuty (.sub 11 3) .established = some ⟨2014, 7, 1, by decide +kernel⟩ ∧
  scope .playDuty (.sub 11 4) = .whole ∧
  originalStart ⟨2014, 6, 11, by decide +kernel⟩ .children .playDuty (.sub 11 4) .established = some ⟨2014, 7, 1, by decide +kernel⟩ := by decide +kernel
-- wsi/2014/373
example : parent .lastAreas = .children ∧ instrument .lastAreas = (2014, 373) := by decide +kernel
example : day ⟨2014, 2, 18, by decide +kernel⟩ .lastAreas = ⟨2014, 2, 28, by decide +kernel⟩ ∧ compare (day ⟨2014, 2, 18, by decide +kernel⟩ .lastAreas) ⟨2014, 2, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩, ⟨2014, 2, 28, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2014, 2, 18, by decide +kernel⟩ .lastAreas) = true := by decide +kernel
example : 
  scope .lastAreas (.sec 57) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 57) .established = none ∧
  scope .lastAreas (.sec 58) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 58) .established = none ∧
  scope .lastAreas (.sec 59) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 59) .established = none ∧
  scope .lastAreas (.sec 60) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 60) .established = none ∧
  scope .lastAreas (.sec 61) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 61) .established = none ∧
  scope .lastAreas (.sec 62) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 62) .established = none ∧
  scope .lastAreas (.sec 64) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 64) .established = none ∧
  scope .lastAreas (.sec 65) = .qualified ∧
  originalStart ⟨2014, 2, 18, by decide +kernel⟩ .children .lastAreas (.sec 65) .established = none := by decide +kernel
-- wsi/2025/1193
example : parent .interpretation = .children ∧ instrument .interpretation = (2025, 1193) := by decide +kernel
example : day ⟨2025, 11, 14, by decide +kernel⟩ .interpretation = ⟨2025, 11, 19, by decide +kernel⟩ ∧ compare (day ⟨2025, 11, 14, by decide +kernel⟩ .interpretation) ⟨2025, 11, 14, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2025, 11, 19, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2025, 11, 14, by decide +kernel⟩ .interpretation) = true := by decide +kernel
example : 
  scope .interpretation (.sec 71) = .whole ∧
  originalStart ⟨2025, 11, 14, by decide +kernel⟩ .children .interpretation (.sec 71) .established = some ⟨2025, 11, 19, by decide +kernel⟩ := by decide +kernel
-- wsi/2011/849
example : parent .charges = .socialCare ∧ instrument .charges = (2011, 849) := by decide +kernel
example : day ⟨2011, 3, 17, by decide +kernel⟩ .charges = ⟨2011, 3, 18, by decide +kernel⟩ ∧ compare (day ⟨2011, 3, 17, by decide +kernel⟩ .charges) ⟨2011, 3, 17, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩, ⟨2011, 3, 18, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 3, 17, by decide +kernel⟩ .charges) = true := by decide +kernel
example : 
  scope .charges (.sec 1) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 1) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 2) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 2) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 3) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 3) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 4) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 4) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 5) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 5) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 6) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 6) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 7) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 7) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 8) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 8) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 9) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 9) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 10) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 10) .established = some ⟨2011, 3, 18, by decide +kernel⟩ := by decide +kernel
example : 
  scope .charges (.sec 11) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 11) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 12) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 12) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 13) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 13) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 14) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 14) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 15) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 15) .established = some ⟨2011, 3, 18, by decide +kernel⟩ ∧
  scope .charges (.sec 16) = .whole ∧
  originalStart ⟨2011, 3, 17, by decide +kernel⟩ .socialCare .charges (.sec 16) .established = some ⟨2011, 3, 18, by decide +kernel⟩ := by decide +kernel
-- wsi/2011/2802
example : parent .levyPowers = .redMeat ∧ instrument .levyPowers = (2011, 2802) := by decide +kernel
example : day ⟨2011, 11, 20, by decide +kernel⟩ .levyPowers = ⟨2011, 11, 28, by decide +kernel⟩ ∧ compare (day ⟨2011, 11, 20, by decide +kernel⟩ .levyPowers) ⟨2011, 11, 20, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 11, 28, by decide +kernel⟩, ⟨2011, 11, 28, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 11, 20, by decide +kernel⟩ .levyPowers) = true := by decide +kernel
example : parent .levyRemainder = .redMeat ∧ instrument .levyRemainder = (2011, 2802) := by decide +kernel
example : day ⟨2011, 11, 20, by decide +kernel⟩ .levyRemainder = ⟨2012, 4, 1, by decide +kernel⟩ ∧ compare (day ⟨2011, 11, 20, by decide +kernel⟩ .levyRemainder) ⟨2011, 11, 20, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩, ⟨2012, 4, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 11, 20, by decide +kernel⟩ .levyRemainder) = true := by decide +kernel
example : 
  scope .levyPowers (.sub 4 3) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyPowers (.sub 4 3) .established = some ⟨2011, 11, 28, by decide +kernel⟩ ∧
  scope .levyPowers (.sub 5 4) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyPowers (.sub 5 4) .established = some ⟨2011, 11, 28, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 1) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 1) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 2) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 2) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 3) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 3) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 4 1) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 4 1) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 4 2) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 4 2) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 4 4) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 4 4) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 4 5) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 4 5) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 4 6) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 4 6) .established = some ⟨2012, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .levyRemainder (.sub 5 1) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 5 1) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 5 2) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 5 2) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 5 3) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 5 3) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sub 5 5) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sub 5 5) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 6) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 6) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 7) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 7) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 8) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 8) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 9) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 9) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 10) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 10) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 11) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 11) .established = some ⟨2012, 4, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .levyRemainder (.sec 12) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 12) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 13) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 13) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 14) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 14) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 15) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 15) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.sec 16) = .whole ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.sec 16) .established = some ⟨2012, 4, 1, by decide +kernel⟩ ∧
  scope .levyRemainder (.schedule 1) = .qualified ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.schedule 1) .established = none ∧
  scope .levyRemainder (.schedule 2) = .qualified ∧
  originalStart ⟨2011, 11, 20, by decide +kernel⟩ .redMeat .levyRemainder (.schedule 2) .established = none := by decide +kernel
-- wsi/2011/2842
example : parent .carerEarly = .carers ∧ instrument .carerEarly = (2011, 2842) := by decide +kernel
example : day ⟨2011, 11, 23, by decide +kernel⟩ .carerEarly = ⟨2011, 11, 24, by decide +kernel⟩ ∧ compare (day ⟨2011, 11, 23, by decide +kernel⟩ .carerEarly) ⟨2011, 11, 23, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩, ⟨2011, 11, 24, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 11, 23, by decide +kernel⟩ .carerEarly) = true := by decide +kernel
example : parent .carerLater = .carers ∧ instrument .carerLater = (2011, 2842) := by decide +kernel
example : day ⟨2011, 11, 23, by decide +kernel⟩ .carerLater = ⟨2012, 1, 1, by decide +kernel⟩ ∧ compare (day ⟨2011, 11, 23, by decide +kernel⟩ .carerLater) ⟨2011, 11, 23, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 1, 1, by decide +kernel⟩, ⟨2012, 1, 1, by decide +kernel⟩, ⟨2012, 1, 1, by decide +kernel⟩, ⟨2012, 1, 1, by decide +kernel⟩, ⟨2012, 1, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 11, 23, by decide +kernel⟩ .carerLater) = true := by decide +kernel
example : 
  scope .carerEarly (.sec 1) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 1) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 2 1) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 2 1) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 2 3) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 2 3) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 2 4) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 2 4) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 2 5) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 2 5) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 3 1) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 3 1) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 3 2) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 3 2) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sec 4) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 4) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sec 5) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 5) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sub 6 4) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sub 6 4) .established = some ⟨2011, 11, 24, by decide +kernel⟩ := by decide +kernel
example : 
  scope .carerEarly (.sec 8) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 8) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sec 10) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 10) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sec 11) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 11) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerEarly (.sec 12) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerEarly (.sec 12) .established = some ⟨2011, 11, 24, by decide +kernel⟩ ∧
  scope .carerLater (.sub 2 2) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sub 2 2) .established = some ⟨2012, 1, 1, by decide +kernel⟩ ∧
  scope .carerLater (.sub 3 3) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sub 3 3) .established = some ⟨2012, 1, 1, by decide +kernel⟩ ∧
  scope .carerLater (.sub 6 1) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sub 6 1) .established = some ⟨2012, 1, 1, by decide +kernel⟩ ∧
  scope .carerLater (.sub 6 2) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sub 6 2) .established = some ⟨2012, 1, 1, by decide +kernel⟩ ∧
  scope .carerLater (.sub 6 3) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sub 6 3) .established = some ⟨2012, 1, 1, by decide +kernel⟩ ∧
  scope .carerLater (.sec 7) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sec 7) .established = some ⟨2012, 1, 1, by decide +kernel⟩ := by decide +kernel
example : 
  scope .carerLater (.sec 9) = .whole ∧
  originalStart ⟨2011, 11, 23, by decide +kernel⟩ .carers .carerLater (.sec 9) .established = some ⟨2012, 1, 1, by decide +kernel⟩ := by decide +kernel
-- wsi/2011/3046
example : parent .advocates = .mentalHealth ∧ instrument .advocates = (2011, 3046) := by decide +kernel
example : day ⟨2011, 12, 18, by decide +kernel⟩ .advocates = ⟨2012, 1, 3, by decide +kernel⟩ ∧ compare (day ⟨2011, 12, 18, by decide +kernel⟩ .advocates) ⟨2011, 12, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩, ⟨2012, 1, 3, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 12, 18, by decide +kernel⟩ .advocates) = true := by decide +kernel
example : parent .informal = .mentalHealth ∧ instrument .informal = (2011, 3046) := by decide +kernel
example : day ⟨2011, 12, 18, by decide +kernel⟩ .informal = ⟨2012, 4, 2, by decide +kernel⟩ ∧ compare (day ⟨2011, 12, 18, by decide +kernel⟩ .informal) ⟨2011, 12, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩, ⟨2012, 4, 2, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 12, 18, by decide +kernel⟩ .informal) = true := by decide +kernel
example : parent .schemes = .mentalHealth ∧ instrument .schemes = (2011, 3046) := by decide +kernel
example : day ⟨2011, 12, 18, by decide +kernel⟩ .schemes = ⟨2012, 5, 8, by decide +kernel⟩ ∧ compare (day ⟨2011, 12, 18, by decide +kernel⟩ .schemes) ⟨2011, 12, 18, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩, ⟨2012, 5, 8, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 12, 18, by decide +kernel⟩ .schemes) = true := by decide +kernel
example : 
  scope .advocates (.sec 31) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 31) .established = none ∧
  scope .advocates (.sec 32) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 32) .established = none ∧
  scope .advocates (.sec 34) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 34) .established = none ∧
  scope .advocates (.sec 35) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 35) .established = some ⟨2012, 1, 3, by decide +kernel⟩ ∧
  scope .advocates (.sec 37) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 37) .established = some ⟨2012, 1, 3, by decide +kernel⟩ ∧
  scope .advocates (.sec 39) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 39) .established = none ∧
  scope .advocates (.sec 40) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 40) .established = none ∧
  scope .advocates (.sec 44) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 44) .established = some ⟨2012, 1, 3, by decide +kernel⟩ ∧
  scope .advocates (.sub 53 1) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sub 53 1) .established = none ∧
  scope .advocates (.sec 54) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.sec 54) .established = none := by decide +kernel
example : 
  scope .advocates (.schedule 1) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.schedule 1) .established = none ∧
  scope .advocates (.schedule 2) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .advocates (.schedule 2) .established = none ∧
  scope .informal (.sec 31) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 31) .established = none ∧
  scope .informal (.sec 33) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 33) .established = none ∧
  scope .informal (.sec 34) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 34) .established = none ∧
  scope .informal (.sec 36) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 36) .established = some ⟨2012, 4, 2, by decide +kernel⟩ ∧
  scope .informal (.sec 38) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 38) .established = some ⟨2012, 4, 2, by decide +kernel⟩ ∧
  scope .informal (.sec 39) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 39) .established = none ∧
  scope .informal (.sec 40) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 40) .established = none ∧
  scope .informal (.sub 53 1) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sub 53 1) .established = none := by decide +kernel
example : 
  scope .informal (.sec 54) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.sec 54) .established = none ∧
  scope .informal (.schedule 1) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.schedule 1) .established = none ∧
  scope .informal (.schedule 2) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .informal (.schedule 2) .established = none ∧
  scope .schemes (.sec 1) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 1) .established = some ⟨2012, 5, 8, by decide +kernel⟩ ∧
  scope .schemes (.sec 2) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 2) .established = some ⟨2012, 5, 8, by decide +kernel⟩ ∧
  scope .schemes (.sec 4) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 4) .established = some ⟨2012, 5, 8, by decide +kernel⟩ ∧
  scope .schemes (.sec 5) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 5) .established = some ⟨2012, 5, 8, by decide +kernel⟩ ∧
  scope .schemes (.sec 11) = .whole ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 11) .established = some ⟨2012, 5, 8, by decide +kernel⟩ ∧
  scope .schemes (.sec 43) = .qualified ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 43) .established = none ∧
  scope .schemes (.sec 45) = .remainder ∧
  originalStart ⟨2011, 12, 18, by decide +kernel⟩ .mentalHealth .schemes (.sec 45) .established = none := by decide +kernel
-- wsi/2012/1397
example : parent .care = .mentalHealth ∧ instrument .care = (2012, 1397) := by decide +kernel
example : day ⟨2012, 5, 28, by decide +kernel⟩ .care = ⟨2012, 6, 6, by decide +kernel⟩ ∧ compare (day ⟨2012, 5, 28, by decide +kernel⟩ .care) ⟨2012, 5, 28, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩, ⟨2012, 6, 6, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 5, 28, by decide +kernel⟩ .care) = true := by decide +kernel
example : 
  scope .care (.sec 12) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 12) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 13) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 13) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 14) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 14) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 15) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 15) .established = none ∧
  scope .care (.sec 16) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 16) .established = none ∧
  scope .care (.sec 17) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 17) .established = none ∧
  scope .care (.sec 18) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 18) .established = none ∧
  scope .care (.sec 19) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 19) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 20) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 20) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 21) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 21) .established = some ⟨2012, 6, 6, by decide +kernel⟩ := by decide +kernel
example : 
  scope .care (.sec 22) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 22) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 23) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 23) .established = none ∧
  scope .care (.sec 24) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 24) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 25) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 25) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 26) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 26) .established = none ∧
  scope .care (.sec 27) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 27) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 28) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 28) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 29) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 29) .established = none ∧
  scope .care (.sec 30) = .whole ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 30) .established = some ⟨2012, 6, 6, by decide +kernel⟩ ∧
  scope .care (.sec 41) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 41) .established = none := by decide +kernel
example : 
  scope .care (.sec 42) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 42) .established = none ∧
  scope .care (.sec 43) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 43) .established = none ∧
  scope .care (.sec 46) = .remainder ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 46) .established = none ∧
  scope .care (.sec 47) = .qualified ∧
  originalStart ⟨2012, 5, 28, by decide +kernel⟩ .mentalHealth .care (.sec 47) .established = none := by decide +kernel
-- wsi/2012/2411
example : parent .primaryCare = .mentalHealth ∧ instrument .primaryCare = (2012, 2411) := by decide +kernel
example : day ⟨2012, 9, 15, by decide +kernel⟩ .primaryCare = ⟨2012, 10, 1, by decide +kernel⟩ ∧ compare (day ⟨2012, 9, 15, by decide +kernel⟩ .primaryCare) ⟨2012, 9, 15, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩, ⟨2012, 10, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 9, 15, by decide +kernel⟩ .primaryCare) = true := by decide +kernel
example : 
  scope .primaryCare (.sec 3) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 3) .established = some ⟨2012, 10, 1, by decide +kernel⟩ ∧
  scope .primaryCare (.sec 6) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 6) .established = some ⟨2012, 10, 1, by decide +kernel⟩ ∧
  scope .primaryCare (.sec 7) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 7) .established = none ∧
  scope .primaryCare (.sec 8) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 8) .established = some ⟨2012, 10, 1, by decide +kernel⟩ ∧
  scope .primaryCare (.sec 9) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 9) .established = some ⟨2012, 10, 1, by decide +kernel⟩ ∧
  scope .primaryCare (.sec 10) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 10) .established = some ⟨2012, 10, 1, by decide +kernel⟩ ∧
  scope .primaryCare (.sec 17) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 17) .established = none ∧
  scope .primaryCare (.sec 18) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 18) .established = none ∧
  scope .primaryCare (.sec 41) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 41) .established = none ∧
  scope .primaryCare (.sec 42) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 42) .established = none := by decide +kernel
example : 
  scope .primaryCare (.sec 43) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 43) .established = none ∧
  scope .primaryCare (.sec 47) = .remainder ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 47) .established = none ∧
  scope .primaryCare (.sec 48) = .whole ∧
  originalStart ⟨2012, 9, 15, by decide +kernel⟩ .mentalHealth .primaryCare (.sec 48) .established = some ⟨2012, 10, 1, by decide +kernel⟩ := by decide +kernel
-- wsi/2011/476
example : parent .waste = .waste ∧ instrument .waste = (2011, 476) := by decide +kernel
example : day ⟨2011, 2, 22, by decide +kernel⟩ .waste = ⟨2011, 3, 4, by decide +kernel⟩ ∧ compare (day ⟨2011, 2, 22, by decide +kernel⟩ .waste) ⟨2011, 2, 22, by decide +kernel⟩ ≠ .lt := by decide +kernel
example : ([⟨2011, 3, 4, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 2, 22, by decide +kernel⟩ .waste) = true := by decide +kernel
example : 
  scope .waste (.sec 3) = .whole ∧
  originalStart ⟨2011, 2, 22, by decide +kernel⟩ .waste .waste (.sec 3) .established = some ⟨2011, 3, 4, by decide +kernel⟩ := by decide +kernel
example : scope .childCare (.para 1 19) = .absent ∧ scope .childCare (.para 1 20) = .absent := by decide +kernel
example : scope .levyRemainder (.sub 4 3) = .absent ∧ scope .levyRemainder (.sub 5 4) = .absent := by decide +kernel
example : scope .carerEarly (.sub 2 2) = .absent ∧ scope .carerLater (.sub 2 2) = .whole := by decide +kernel
example : scope .schemes (.sec 45) = .remainder ∧ scope .schemes (.sec 43) = .qualified := by decide +kernel
example : scope .advocates (.sec 31) = .qualified ∧ scope .informal (.sec 31) = .remainder := by decide +kernel
example : scope .primaryCare (.sec 17) = .remainder ∧ scope .care (.sec 17) = .qualified := by decide +kernel
example : 9 + 67 + 6 + 21 + 1 + 8 + 10 + 2 + 8 + 1 + 16 + 47 + 15 + 44 + 24 + 13 + 1 = 293 := by decide +kernel
