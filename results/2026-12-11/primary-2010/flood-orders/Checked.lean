import UKLaw.Legislation.FloodOrders2010

open UKLaw UKLaw.Legislation.FloodOrders2010
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- uksi/2010/2169
example : instrument .firstPowers = (2010, 2169) ∧ day ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers = ⟨2010, 9, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩, ⟨2010, 9, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers && compare d ⟨2010, 8, 31, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .october = (2010, 2169) ∧ day ⟨2010, 8, 31, by decide +kernel⟩ .october = ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩, ⟨2010, 10, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2010, 8, 31, by decide +kernel⟩ .october && compare d ⟨2010, 8, 31, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .firstPowers (.sec 4) = .qualified ∧ area .firstPowers (.sec 4) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 4) .established = none ∧
  scope .firstPowers (.sec 1) = .qualified ∧ area .firstPowers (.sec 1) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 1) .established = none ∧
  scope .firstPowers (.sec 2) = .qualified ∧ area .firstPowers (.sec 2) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 2) .established = none ∧
  scope .firstPowers (.sec 3) = .qualified ∧ area .firstPowers (.sec 3) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 3) .established = none ∧
  scope .firstPowers (.sec 6) = .qualified ∧ area .firstPowers (.sec 6) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 6) .established = none ∧
  scope .firstPowers (.sec 36) = .qualified ∧ area .firstPowers (.sec 36) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .firstPowers (.sec 36) .established = none ∧
  scope .october (.sec 1) = .remainder ∧ area .october (.sec 1) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 1) .established = none ∧
  scope .october (.sec 2) = .remainder ∧ area .october (.sec 2) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 2) .established = none ∧
  scope .october (.sec 3) = .remainder ∧ area .october (.sec 3) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 3) .established = none ∧
  scope .october (.sec 4) = .remainder ∧ area .october (.sec 4) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 4) .established = none := by decide +kernel
example : 
  scope .october (.sec 6) = .remainder ∧ area .october (.sec 6) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 6) .established = none ∧
  scope .october (.sec 36) = .remainder ∧ area .october (.sec 36) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 36) .established = none ∧
  scope .october (.sec 5) = .whole ∧ area .october (.sec 5) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 5) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 13) = .whole ∧ area .october (.sec 13) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 13) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sub 16 3) = .whole ∧ area .october (.sub 16 3) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 16 3) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 20) = .whole ∧ area .october (.sec 20) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 20) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sub 22 2) = .whole ∧ area .october (.sub 22 2) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 22 2) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 24) = .whole ∧ area .october (.sec 24) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 24) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 26) = .whole ∧ area .october (.sec 26) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 26) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 28) = .whole ∧ area .october (.sec 28) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 28) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .october (.sec 29) = .whole ∧ area .october (.sec 29) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 29) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 40) = .whole ∧ area .october (.sec 40) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 40) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 41) = .whole ∧ area .october (.sec 41) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 41) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 47) = .whole ∧ area .october (.sec 47) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 47) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.sec 7) = .whole ∧ area .october (.sec 7) = .E ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 7) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .E) ∧
  scope .october (.sec 9) = .whole ∧ area .october (.sec 9) = .E ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 9) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .E) ∧
  scope .october (.sub 16 1) = .whole ∧ area .october (.sub 16 1) = .E ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 16 1) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .E) ∧
  scope .october (.sec 8) = .whole ∧ area .october (.sec 8) = .W ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 8) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .W) ∧
  scope .october (.sec 10) = .whole ∧ area .october (.sec 10) = .W ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 10) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .W) ∧
  scope .october (.sub 16 2) = .whole ∧ area .october (.sub 16 2) = .W ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 16 2) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .october (.sub 17 2) = .qualified ∧ area .october (.sub 17 2) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 17 2) .established = none ∧
  scope .october (.sub 17 3) = .qualified ∧ area .october (.sub 17 3) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 17 3) .established = none ∧
  scope .october (.committee 'b') = .qualified ∧ area .october (.committee 'b') = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.committee 'b') .established = none ∧
  scope .october (.committee 'c') = .qualified ∧ area .october (.committee 'c') = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.committee 'c') .established = none ∧
  scope .october (.sec 31) = .qualified ∧ area .october (.sec 31) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 31) .established = none ∧
  scope .october (.sec 34) = .qualified ∧ area .october (.sec 34) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 34) .established = none ∧
  scope .october (.sec 35) = .qualified ∧ area .october (.sec 35) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 35) .established = none ∧
  scope .october (.sec 42) = .qualified ∧ area .october (.sec 42) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 42) .established = none ∧
  scope .october (.sec 43) = .qualified ∧ area .october (.sec 43) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 43) .established = none ∧
  scope .october (.sec 45) = .qualified ∧ area .october (.sec 45) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sec 45) .established = none := by decide +kernel
example : 
  scope .october (.sub 46 1) = .whole ∧ area .october (.sub 46 1) = .S ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 46 1) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .S) ∧
  scope .october (.sub 46 2) = .qualified ∧ area .october (.sub 46 2) = .EWS ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 46 2) .established = none ∧
  scope .october (.sub 46 3) = .qualified ∧ area .october (.sub 46 3) = .EWS ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 46 3) .established = none ∧
  scope .october (.sub 46 4) = .qualified ∧ area .october (.sub 46 4) = .EWS ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 46 4) .established = none ∧
  scope .october (.sub 46 5) = .qualified ∧ area .october (.sub 46 5) = .EWS ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.sub 46 5) .established = none ∧
  scope .october (.para 2 25) = .whole ∧ area .october (.para 2 25) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 2 25) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.para 2 28) = .whole ∧ area .october (.para 2 28) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 2 28) .established = some (⟨2010, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .october (.para 2 54) = .qualified ∧ area .october (.para 2 54) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 2 54) .established = none ∧
  scope .october (.para 5 3) = .qualified ∧ area .october (.para 5 3) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 5 3) .established = none ∧
  scope .october (.para 5 5) = .qualified ∧ area .october (.para 5 5) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 5 5) .established = none := by decide +kernel
example : 
  scope .october (.para 5 6) = .qualified ∧ area .october (.para 5 6) = .EW ∧
  originalStart ⟨2010, 8, 31, by decide +kernel⟩ .october (.para 5 6) .established = none := by decide +kernel
-- uksi/2011/1770
example : instrument .englishCoast = (2011, 1770) ∧ day ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast = ⟨2011, 7, 19, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩, ⟨2011, 7, 19, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast && compare d ⟨2011, 7, 18, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .englishCoast (.sec 11) = .whole ∧ area .englishCoast (.sec 11) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.sec 11) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.sec 18) = .whole ∧ area .englishCoast (.sec 18) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.sec 18) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.sec 31) = .qualified ∧ area .englishCoast (.sec 31) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.sec 31) .established = none ∧
  scope .englishCoast (.para 2 1) = .whole ∧ area .englishCoast (.para 2 1) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 1) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 2) = .whole ∧ area .englishCoast (.para 2 2) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 2) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 3) = .whole ∧ area .englishCoast (.para 2 3) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 3) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 4) = .whole ∧ area .englishCoast (.para 2 4) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 4) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 5) = .whole ∧ area .englishCoast (.para 2 5) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 5) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 6) = .whole ∧ area .englishCoast (.para 2 6) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 6) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 7) = .whole ∧ area .englishCoast (.para 2 7) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 7) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) := by decide +kernel
example : 
  scope .englishCoast (.para 2 8) = .whole ∧ area .englishCoast (.para 2 8) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 8) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 9) = .whole ∧ area .englishCoast (.para 2 9) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 9) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 10) = .whole ∧ area .englishCoast (.para 2 10) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 10) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 11) = .whole ∧ area .englishCoast (.para 2 11) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 11) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 12) = .whole ∧ area .englishCoast (.para 2 12) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 12) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 13) = .whole ∧ area .englishCoast (.para 2 13) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 13) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 14) = .whole ∧ area .englishCoast (.para 2 14) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 14) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 15) = .whole ∧ area .englishCoast (.para 2 15) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 15) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 16) = .whole ∧ area .englishCoast (.para 2 16) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 16) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 17) = .whole ∧ area .englishCoast (.para 2 17) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 17) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) := by decide +kernel
example : 
  scope .englishCoast (.para 2 18) = .whole ∧ area .englishCoast (.para 2 18) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 18) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 19) = .whole ∧ area .englishCoast (.para 2 19) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 19) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 20) = .whole ∧ area .englishCoast (.para 2 20) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 20) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 21) = .whole ∧ area .englishCoast (.para 2 21) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 21) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 22) = .whole ∧ area .englishCoast (.para 2 22) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 22) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 23) = .whole ∧ area .englishCoast (.para 2 23) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 23) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 24) = .whole ∧ area .englishCoast (.para 2 24) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 24) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 29) = .whole ∧ area .englishCoast (.para 2 29) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 29) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 30) = .whole ∧ area .englishCoast (.para 2 30) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 30) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 35) = .whole ∧ area .englishCoast (.para 2 35) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 35) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) := by decide +kernel
example : 
  scope .englishCoast (.para 2 36) = .whole ∧ area .englishCoast (.para 2 36) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 36) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 38) = .whole ∧ area .englishCoast (.para 2 38) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 38) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 39) = .whole ∧ area .englishCoast (.para 2 39) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 39) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 45) = .whole ∧ area .englishCoast (.para 2 45) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 45) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 46) = .whole ∧ area .englishCoast (.para 2 46) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 46) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 47) = .whole ∧ area .englishCoast (.para 2 47) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 47) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) ∧
  scope .englishCoast (.para 2 49) = .whole ∧ area .englishCoast (.para 2 49) = .E ∧
  originalStart ⟨2011, 7, 18, by decide +kernel⟩ .englishCoast (.para 2 49) .established = some (⟨2011, 7, 19, by decide +kernel⟩, .E) := by decide +kernel
-- uksi/2011/2204
example : instrument .reservoirPowers = (2011, 2204) ∧ day ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers = ⟨2011, 10, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers && compare d ⟨2011, 9, 5, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .welshCoast = (2011, 2204) ∧ day ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast = ⟨2011, 10, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩, ⟨2011, 10, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast && compare d ⟨2011, 9, 5, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .strategies = (2011, 2204) ∧ day ⟨2011, 9, 5, by decide +kernel⟩ .strategies = ⟨2011, 11, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 11, 1, by decide +kernel⟩, ⟨2011, 11, 1, by decide +kernel⟩, ⟨2011, 11, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 9, 5, by decide +kernel⟩ .strategies && compare d ⟨2011, 9, 5, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .reservoirPowers (.sec 27) = .whole ∧ area .reservoirPowers (.sec 27) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.sec 27) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.sec 33) = .qualified ∧ area .reservoirPowers (.sec 33) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.sec 33) .established = none ∧
  scope .reservoirPowers (.sec 44) = .whole ∧ area .reservoirPowers (.sec 44) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.sec 44) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.para 4 1) = .whole ∧ area .reservoirPowers (.para 4 1) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 1) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.para 4 2) = .qualified ∧ area .reservoirPowers (.para 4 2) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 2) .established = none ∧
  scope .reservoirPowers (.para 4 4) = .qualified ∧ area .reservoirPowers (.para 4 4) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 4) .established = none ∧
  scope .reservoirPowers (.para 4 7) = .qualified ∧ area .reservoirPowers (.para 4 7) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 7) .established = none ∧
  scope .reservoirPowers (.para 4 10) = .qualified ∧ area .reservoirPowers (.para 4 10) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 10) .established = none ∧
  scope .reservoirPowers (.para 4 12) = .qualified ∧ area .reservoirPowers (.para 4 12) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 12) .established = none ∧
  scope .reservoirPowers (.para 4 25) = .qualified ∧ area .reservoirPowers (.para 4 25) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 25) .established = none := by decide +kernel
example : 
  scope .reservoirPowers (.para 4 27) = .qualified ∧ area .reservoirPowers (.para 4 27) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 27) .established = none ∧
  scope .reservoirPowers (.para 4 30) = .qualified ∧ area .reservoirPowers (.para 4 30) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 30) .established = none ∧
  scope .reservoirPowers (.para 4 32) = .qualified ∧ area .reservoirPowers (.para 4 32) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 32) .established = none ∧
  scope .reservoirPowers (.para 4 33) = .qualified ∧ area .reservoirPowers (.para 4 33) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 33) .established = none ∧
  scope .reservoirPowers (.para 4 37) = .qualified ∧ area .reservoirPowers (.para 4 37) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 37) .established = none ∧
  scope .reservoirPowers (.para 4 22) = .qualified ∧ area .reservoirPowers (.para 4 22) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 22) .established = none ∧
  scope .reservoirPowers (.para 4 31) = .qualified ∧ area .reservoirPowers (.para 4 31) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 31) .established = none ∧
  scope .reservoirPowers (.para 4 38) = .whole ∧ area .reservoirPowers (.para 4 38) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 38) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.para 4 39) = .whole ∧ area .reservoirPowers (.para 4 39) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 39) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.para 4 40) = .whole ∧ area .reservoirPowers (.para 4 40) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 40) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .reservoirPowers (.para 4 42) = .whole ∧ area .reservoirPowers (.para 4 42) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 42) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EW) ∧
  scope .reservoirPowers (.para 4 43) = .whole ∧ area .reservoirPowers (.para 4 43) = .EWS ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .reservoirPowers (.para 4 43) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .EWS) ∧
  scope .welshCoast (.sec 31) = .qualified ∧ area .welshCoast (.sec 31) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.sec 31) .established = none ∧
  scope .welshCoast (.para 2 1) = .whole ∧ area .welshCoast (.para 2 1) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 1) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 2) = .whole ∧ area .welshCoast (.para 2 2) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 2) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 3) = .whole ∧ area .welshCoast (.para 2 3) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 3) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 4) = .whole ∧ area .welshCoast (.para 2 4) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 4) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 5) = .whole ∧ area .welshCoast (.para 2 5) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 5) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 6) = .whole ∧ area .welshCoast (.para 2 6) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 6) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 7) = .whole ∧ area .welshCoast (.para 2 7) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 7) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshCoast (.para 2 8) = .whole ∧ area .welshCoast (.para 2 8) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 8) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 9) = .whole ∧ area .welshCoast (.para 2 9) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 9) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 10) = .whole ∧ area .welshCoast (.para 2 10) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 10) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 11) = .whole ∧ area .welshCoast (.para 2 11) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 11) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 12) = .whole ∧ area .welshCoast (.para 2 12) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 12) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 13) = .whole ∧ area .welshCoast (.para 2 13) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 13) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 14) = .whole ∧ area .welshCoast (.para 2 14) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 14) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 15) = .whole ∧ area .welshCoast (.para 2 15) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 15) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 16) = .whole ∧ area .welshCoast (.para 2 16) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 16) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 17) = .whole ∧ area .welshCoast (.para 2 17) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 17) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshCoast (.para 2 18) = .whole ∧ area .welshCoast (.para 2 18) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 18) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 19) = .whole ∧ area .welshCoast (.para 2 19) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 19) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 20) = .whole ∧ area .welshCoast (.para 2 20) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 20) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 21) = .whole ∧ area .welshCoast (.para 2 21) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 21) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 22) = .whole ∧ area .welshCoast (.para 2 22) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 22) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 23) = .whole ∧ area .welshCoast (.para 2 23) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 23) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 24) = .whole ∧ area .welshCoast (.para 2 24) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 24) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 29) = .whole ∧ area .welshCoast (.para 2 29) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 29) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 30) = .whole ∧ area .welshCoast (.para 2 30) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 30) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 35) = .whole ∧ area .welshCoast (.para 2 35) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 35) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshCoast (.para 2 36) = .whole ∧ area .welshCoast (.para 2 36) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 36) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 38) = .whole ∧ area .welshCoast (.para 2 38) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 38) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 39) = .whole ∧ area .welshCoast (.para 2 39) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 39) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 45) = .whole ∧ area .welshCoast (.para 2 45) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 45) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 46) = .whole ∧ area .welshCoast (.para 2 46) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 46) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 47) = .whole ∧ area .welshCoast (.para 2 47) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 47) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .welshCoast (.para 2 49) = .whole ∧ area .welshCoast (.para 2 49) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .welshCoast (.para 2 49) .established = some (⟨2011, 10, 1, by decide +kernel⟩, .W) ∧
  scope .strategies (.sec 11) = .whole ∧ area .strategies (.sec 11) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .strategies (.sec 11) .established = some (⟨2011, 11, 1, by decide +kernel⟩, .W) ∧
  scope .strategies (.sec 12) = .whole ∧ area .strategies (.sec 12) = .EW ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .strategies (.sec 12) .established = some (⟨2011, 11, 1, by decide +kernel⟩, .EW) ∧
  scope .strategies (.sec 18) = .whole ∧ area .strategies (.sec 18) = .W ∧
  originalStart ⟨2011, 9, 5, by decide +kernel⟩ .strategies (.sec 18) .established = some (⟨2011, 11, 1, by decide +kernel⟩, .W) := by decide +kernel
-- uksi/2011/2856
example : instrument .incidental = (2011, 2856) ∧ day ⟨2011, 11, 28, by decide +kernel⟩ .incidental = ⟨2011, 12, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 12, 1, by decide +kernel⟩, ⟨2011, 12, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 11, 28, by decide +kernel⟩ .incidental && compare d ⟨2011, 11, 28, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .incidental (.sec 38) = .remainder ∧ area .incidental (.sec 38) = .EW ∧
  originalStart ⟨2011, 11, 28, by decide +kernel⟩ .incidental (.sec 38) .established = none ∧
  scope .incidental (.sec 39) = .remainder ∧ area .incidental (.sec 39) = .EW ∧
  originalStart ⟨2011, 11, 28, by decide +kernel⟩ .incidental (.sec 39) .established = none := by decide +kernel
-- uksi/2011/694
example : instrument .committees = (2011, 694) ∧ day ⟨2011, 3, 7, by decide +kernel⟩ .committees = ⟨2011, 4, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩, ⟨2011, 4, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 3, 7, by decide +kernel⟩ .committees && compare d ⟨2011, 3, 7, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .investigations = (2011, 694) ∧ day ⟨2011, 3, 7, by decide +kernel⟩ .investigations = ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 4, 6, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 3, 7, by decide +kernel⟩ .investigations && compare d ⟨2011, 3, 7, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .welshSanctions = (2011, 694) ∧ day ⟨2011, 3, 7, by decide +kernel⟩ .welshSanctions = ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 4, 6, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 3, 7, by decide +kernel⟩ .welshSanctions && compare d ⟨2011, 3, 7, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .committees (.sub 17 1) = .whole ∧ area .committees (.sub 17 1) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sub 17 1) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.sub 17 4) = .whole ∧ area .committees (.sub 17 4) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sub 17 4) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.sub 17 2) = .remainder ∧ area .committees (.sub 17 2) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sub 17 2) .established = none ∧
  scope .committees (.sub 17 3) = .remainder ∧ area .committees (.sub 17 3) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sub 17 3) .established = none ∧
  scope .committees (.committee 'a') = .whole ∧ area .committees (.committee 'a') = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.committee 'a') .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.committee 'b') = .remainder ∧ area .committees (.committee 'b') = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.committee 'b') .established = none ∧
  scope .committees (.committee 'c') = .remainder ∧ area .committees (.committee 'c') = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.committee 'c') .established = none ∧
  scope .committees (.sec 23) = .whole ∧ area .committees (.sec 23) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sec 23) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.sec 25) = .whole ∧ area .committees (.sec 25) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sec 25) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.sec 31) = .qualified ∧ area .committees (.sec 31) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sec 31) .established = none := by decide +kernel
example : 
  scope .committees (.sec 34) = .qualified ∧ area .committees (.sec 34) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.sec 34) .established = none ∧
  scope .committees (.para 2 40) = .whole ∧ area .committees (.para 2 40) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 40) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 41) = .whole ∧ area .committees (.para 2 41) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 41) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 43) = .whole ∧ area .committees (.para 2 43) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 43) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 44) = .whole ∧ area .committees (.para 2 44) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 44) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 48) = .whole ∧ area .committees (.para 2 48) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 48) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 50) = .whole ∧ area .committees (.para 2 50) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 50) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 51) = .whole ∧ area .committees (.para 2 51) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 51) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 52) = .whole ∧ area .committees (.para 2 52) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 52) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 2 53) = .whole ∧ area .committees (.para 2 53) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 2 53) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .committees (.para 5 1) = .whole ∧ area .committees (.para 5 1) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 5 1) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 5 2) = .whole ∧ area .committees (.para 5 2) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 5 2) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 5 4) = .whole ∧ area .committees (.para 5 4) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 5 4) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .committees (.para 5 7) = .whole ∧ area .committees (.para 5 7) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .committees (.para 5 7) .established = some (⟨2011, 4, 1, by decide +kernel⟩, .EW) ∧
  scope .investigations (.sec 14) = .whole ∧ area .investigations (.sec 14) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 14) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .investigations (.sec 19) = .whole ∧ area .investigations (.sec 19) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 19) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .investigations (.sec 21) = .whole ∧ area .investigations (.sec 21) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 21) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .investigations (.sec 30) = .qualified ∧ area .investigations (.sec 30) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 30) .established = none ∧
  scope .investigations (.sec 31) = .qualified ∧ area .investigations (.sec 31) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 31) .established = none ∧
  scope .investigations (.sec 37) = .whole ∧ area .investigations (.sec 37) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.sec 37) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .investigations (.para 1 15) = .qualified ∧ area .investigations (.para 1 15) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.para 1 15) .established = none ∧
  scope .investigations (.para 1 16) = .qualified ∧ area .investigations (.para 1 16) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.para 1 16) .established = none ∧
  scope .investigations (.para 1 17) = .whole ∧ area .investigations (.para 1 17) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.para 1 17) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .investigations (.para 2 37) = .whole ∧ area .investigations (.para 2 37) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.para 2 37) .established = some (⟨2011, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .investigations (.para 2 54) = .remainder ∧ area .investigations (.para 2 54) = .EW ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .investigations (.para 2 54) .established = none ∧
  scope .welshSanctions (.sec 15) = .remainder ∧ area .welshSanctions (.sec 15) = .W ∧
  originalStart ⟨2011, 3, 7, by decide +kernel⟩ .welshSanctions (.sec 15) .established = none := by decide +kernel
-- uksi/2011/95
example : instrument .controls = (2011, 95) ∧ day ⟨2011, 1, 18, by decide +kernel⟩ .controls = ⟨2011, 1, 18, by decide +kernel⟩ := by decide +kernel
example : ([⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 1, 18, by decide +kernel⟩, ⟨2011, 1, 18, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2011, 1, 18, by decide +kernel⟩ .controls && compare d ⟨2011, 1, 18, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .controls (.sec 15) = .qualified ∧ area .controls (.sec 15) = .EW ∧
  originalStart ⟨2011, 1, 18, by decide +kernel⟩ .controls (.sec 15) .established = none ∧
  scope .controls (.sec 38) = .qualified ∧ area .controls (.sec 38) = .EW ∧
  originalStart ⟨2011, 1, 18, by decide +kernel⟩ .controls (.sec 38) .established = none ∧
  scope .controls (.sec 39) = .qualified ∧ area .controls (.sec 39) = .EW ∧
  originalStart ⟨2011, 1, 18, by decide +kernel⟩ .controls (.sec 39) .established = none := by decide +kernel
-- uksi/2012/2000
example : instrument .features = (2012, 2000) ∧ day ⟨2012, 7, 30, by decide +kernel⟩ .features = ⟨2012, 8, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩, ⟨2012, 8, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 7, 30, by decide +kernel⟩ .features && compare d ⟨2012, 7, 30, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .features (.sec 30) = .remainder ∧ area .features (.sec 30) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.sec 30) .established = none ∧
  scope .features (.para 1 1) = .whole ∧ area .features (.para 1 1) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 1) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 2) = .whole ∧ area .features (.para 1 2) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 2) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 3) = .whole ∧ area .features (.para 1 3) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 3) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 4) = .whole ∧ area .features (.para 1 4) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 4) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 5) = .whole ∧ area .features (.para 1 5) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 5) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 6) = .whole ∧ area .features (.para 1 6) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 6) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 7) = .whole ∧ area .features (.para 1 7) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 7) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 8) = .whole ∧ area .features (.para 1 8) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 8) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 9) = .whole ∧ area .features (.para 1 9) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 9) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .features (.para 1 10) = .whole ∧ area .features (.para 1 10) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 10) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 11) = .whole ∧ area .features (.para 1 11) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 11) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 12) = .whole ∧ area .features (.para 1 12) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 12) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 13) = .whole ∧ area .features (.para 1 13) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 13) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 14) = .whole ∧ area .features (.para 1 14) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 14) .established = some (⟨2012, 8, 1, by decide +kernel⟩, .EW) ∧
  scope .features (.para 1 15) = .remainder ∧ area .features (.para 1 15) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 15) .established = none ∧
  scope .features (.para 1 16) = .remainder ∧ area .features (.para 1 16) = .EW ∧
  originalStart ⟨2012, 7, 30, by decide +kernel⟩ .features (.para 1 16) .established = none := by decide +kernel
-- uksi/2012/879
example : instrument .drainage = (2012, 879) ∧ day ⟨2012, 3, 19, by decide +kernel⟩ .drainage = ⟨2012, 4, 6, by decide +kernel⟩ := by decide +kernel
example : ([⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩, ⟨2012, 4, 6, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 3, 19, by decide +kernel⟩ .drainage && compare d ⟨2012, 3, 19, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .drainage (.sec 31) = .qualified ∧ area .drainage (.sec 31) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.sec 31) .established = none ∧
  scope .drainage (.para 2 26) = .whole ∧ area .drainage (.para 2 26) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.para 2 26) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.para 2 27) = .whole ∧ area .drainage (.para 2 27) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.para 2 27) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.para 2 31) = .whole ∧ area .drainage (.para 2 31) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.para 2 31) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.para 2 33) = .whole ∧ area .drainage (.para 2 33) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.para 2 33) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.para 2 34) = .whole ∧ area .drainage (.para 2 34) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.para 2 34) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.consent 1) = .whole ∧ area .drainage (.consent 1) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 1) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.consent 2) = .whole ∧ area .drainage (.consent 2) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 2) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.consent 3) = .whole ∧ area .drainage (.consent 3) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 3) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.consent 5) = .whole ∧ area .drainage (.consent 5) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 5) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) := by decide +kernel
example : 
  scope .drainage (.consent 6) = .whole ∧ area .drainage (.consent 6) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 6) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) ∧
  scope .drainage (.consent 7) = .whole ∧ area .drainage (.consent 7) = .EW ∧
  originalStart ⟨2012, 3, 19, by decide +kernel⟩ .drainage (.consent 7) .established = some (⟨2012, 4, 6, by decide +kernel⟩, .EW) := by decide +kernel
-- uksi/2013/1590
example : instrument .englishReservoirs = (2013, 1590) ∧ day ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs = ⟨2013, 7, 30, by decide +kernel⟩ := by decide +kernel
example : ([⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩, ⟨2013, 7, 30, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs && compare d ⟨2013, 7, 3, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .englishReservoirs (.sec 33) = .qualified ∧ area .englishReservoirs (.sec 33) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.sec 33) .established = none ∧
  scope .englishReservoirs (.para 4 2) = .qualified ∧ area .englishReservoirs (.para 4 2) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 2) .established = none ∧
  scope .englishReservoirs (.para 4 10) = .qualified ∧ area .englishReservoirs (.para 4 10) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 10) .established = none ∧
  scope .englishReservoirs (.para 4 25) = .qualified ∧ area .englishReservoirs (.para 4 25) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 25) .established = none ∧
  scope .englishReservoirs (.para 4 3) = .whole ∧ area .englishReservoirs (.para 4 3) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 3) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 5) = .whole ∧ area .englishReservoirs (.para 4 5) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 5) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 6) = .whole ∧ area .englishReservoirs (.para 4 6) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 6) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 8) = .whole ∧ area .englishReservoirs (.para 4 8) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 8) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 9) = .whole ∧ area .englishReservoirs (.para 4 9) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 9) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 11) = .whole ∧ area .englishReservoirs (.para 4 11) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 11) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) := by decide +kernel
example : 
  scope .englishReservoirs (.para 4 13) = .whole ∧ area .englishReservoirs (.para 4 13) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 13) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 14) = .whole ∧ area .englishReservoirs (.para 4 14) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 14) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 15) = .whole ∧ area .englishReservoirs (.para 4 15) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 15) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 16) = .whole ∧ area .englishReservoirs (.para 4 16) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 16) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 17) = .whole ∧ area .englishReservoirs (.para 4 17) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 17) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 18) = .whole ∧ area .englishReservoirs (.para 4 18) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 18) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 19) = .whole ∧ area .englishReservoirs (.para 4 19) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 19) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 20) = .whole ∧ area .englishReservoirs (.para 4 20) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 20) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 21) = .whole ∧ area .englishReservoirs (.para 4 21) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 21) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 23) = .whole ∧ area .englishReservoirs (.para 4 23) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 23) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) := by decide +kernel
example : 
  scope .englishReservoirs (.para 4 24) = .whole ∧ area .englishReservoirs (.para 4 24) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 24) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 26) = .whole ∧ area .englishReservoirs (.para 4 26) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 26) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 28) = .whole ∧ area .englishReservoirs (.para 4 28) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 28) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 29) = .whole ∧ area .englishReservoirs (.para 4 29) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 29) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 34) = .whole ∧ area .englishReservoirs (.para 4 34) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 34) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 35) = .whole ∧ area .englishReservoirs (.para 4 35) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 35) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 36) = .whole ∧ area .englishReservoirs (.para 4 36) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 36) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 41) = .whole ∧ area .englishReservoirs (.para 4 41) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 41) .established = some (⟨2013, 7, 30, by decide +kernel⟩, .E) ∧
  scope .englishReservoirs (.para 4 4) = .remainder ∧ area .englishReservoirs (.para 4 4) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 4) .established = none ∧
  scope .englishReservoirs (.para 4 7) = .remainder ∧ area .englishReservoirs (.para 4 7) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 7) .established = none := by decide +kernel
example : 
  scope .englishReservoirs (.para 4 12) = .remainder ∧ area .englishReservoirs (.para 4 12) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 12) .established = none ∧
  scope .englishReservoirs (.para 4 22) = .remainder ∧ area .englishReservoirs (.para 4 22) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 22) .established = none ∧
  scope .englishReservoirs (.para 4 27) = .remainder ∧ area .englishReservoirs (.para 4 27) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 27) .established = none ∧
  scope .englishReservoirs (.para 4 33) = .remainder ∧ area .englishReservoirs (.para 4 33) = .E ∧
  originalStart ⟨2013, 7, 3, by decide +kernel⟩ .englishReservoirs (.para 4 33) .established = none := by decide +kernel
-- uksi/2024/35
example : instrument .administration = (2024, 35) ∧ day ⟨2024, 1, 11, by decide +kernel⟩ .administration = ⟨2024, 1, 12, by decide +kernel⟩ := by decide +kernel
example : ([⟨2024, 1, 12, by decide +kernel⟩, ⟨2024, 1, 12, by decide +kernel⟩, ⟨2024, 1, 12, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2024, 1, 11, by decide +kernel⟩ .administration && compare d ⟨2024, 1, 11, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .administration (.sec 34) = .qualified ∧ area .administration (.sec 34) = .EW ∧
  originalStart ⟨2024, 1, 11, by decide +kernel⟩ .administration (.sec 34) .established = none ∧
  scope .administration (.para 5 3) = .remainder ∧ area .administration (.para 5 3) = .EW ∧
  originalStart ⟨2024, 1, 11, by decide +kernel⟩ .administration (.para 5 3) .established = none ∧
  scope .administration (.para 5 5) = .remainder ∧ area .administration (.para 5 5) = .EW ∧
  originalStart ⟨2024, 1, 11, by decide +kernel⟩ .administration (.para 5 5) .established = none := by decide +kernel
-- uksi/2024/363
example : instrument .administrationLast = (2024, 363) ∧ day ⟨2024, 3, 12, by decide +kernel⟩ .administrationLast = ⟨2024, 3, 15, by decide +kernel⟩ := by decide +kernel
example : ([⟨2024, 3, 15, by decide +kernel⟩, ⟨2024, 3, 15, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2024, 3, 12, by decide +kernel⟩ .administrationLast && compare d ⟨2024, 3, 12, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .administrationLast (.sec 34) = .qualified ∧ area .administrationLast (.sec 34) = .EW ∧
  originalStart ⟨2024, 3, 12, by decide +kernel⟩ .administrationLast (.sec 34) .established = none ∧
  scope .administrationLast (.para 5 6) = .remainder ∧ area .administrationLast (.para 5 6) = .EW ∧
  originalStart ⟨2024, 3, 12, by decide +kernel⟩ .administrationLast (.para 5 6) .established = none := by decide +kernel
-- wsi/2012/2048
example : instrument .agreements = (2012, 2048) ∧ day ⟨2012, 8, 6, by decide +kernel⟩ .agreements = ⟨2012, 10, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2012, 10, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2012, 8, 6, by decide +kernel⟩ .agreements && compare d ⟨2012, 8, 6, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .agreements (.sec 42) = .qualified ∧ area .agreements (.sec 42) = .EW ∧
  originalStart ⟨2012, 8, 6, by decide +kernel⟩ .agreements (.sec 42) .established = none := by decide +kernel
-- wsi/2014/3155
example : instrument .charges = (2014, 3155) ∧ day ⟨2014, 12, 2, by decide +kernel⟩ .charges = ⟨2015, 1, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2015, 1, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2014, 12, 2, by decide +kernel⟩ .charges && compare d ⟨2014, 12, 2, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .charges (.sec 45) = .qualified ∧ area .charges (.sec 45) = .EW ∧
  originalStart ⟨2014, 12, 2, by decide +kernel⟩ .charges (.sec 45) .established = none := by decide +kernel
-- wsi/2016/79
example : instrument .welshReservoirs = (2016, 79) ∧ day ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs = ⟨2016, 4, 1, by decide +kernel⟩ := by decide +kernel
example : ([⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩, ⟨2016, 4, 1, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs && compare d ⟨2016, 1, 26, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .welshReservoirs (.sec 33) = .qualified ∧ area .welshReservoirs (.sec 33) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.sec 33) .established = none ∧
  scope .welshReservoirs (.para 4 2) = .remainder ∧ area .welshReservoirs (.para 4 2) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 2) .established = none ∧
  scope .welshReservoirs (.para 4 4) = .remainder ∧ area .welshReservoirs (.para 4 4) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 4) .established = none ∧
  scope .welshReservoirs (.para 4 7) = .remainder ∧ area .welshReservoirs (.para 4 7) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 7) .established = none ∧
  scope .welshReservoirs (.para 4 10) = .remainder ∧ area .welshReservoirs (.para 4 10) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 10) .established = none ∧
  scope .welshReservoirs (.para 4 3) = .whole ∧ area .welshReservoirs (.para 4 3) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 3) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 5) = .whole ∧ area .welshReservoirs (.para 4 5) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 5) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 6) = .whole ∧ area .welshReservoirs (.para 4 6) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 6) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 8) = .whole ∧ area .welshReservoirs (.para 4 8) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 8) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 9) = .whole ∧ area .welshReservoirs (.para 4 9) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 9) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshReservoirs (.para 4 11) = .whole ∧ area .welshReservoirs (.para 4 11) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 11) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 13) = .whole ∧ area .welshReservoirs (.para 4 13) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 13) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 14) = .whole ∧ area .welshReservoirs (.para 4 14) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 14) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 12) = .qualified ∧ area .welshReservoirs (.para 4 12) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 12) .established = none ∧
  scope .welshReservoirs (.para 4 15) = .qualified ∧ area .welshReservoirs (.para 4 15) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 15) .established = none ∧
  scope .welshReservoirs (.para 4 16) = .qualified ∧ area .welshReservoirs (.para 4 16) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 16) .established = none ∧
  scope .welshReservoirs (.para 4 17) = .qualified ∧ area .welshReservoirs (.para 4 17) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 17) .established = none ∧
  scope .welshReservoirs (.para 4 18) = .qualified ∧ area .welshReservoirs (.para 4 18) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 18) .established = none ∧
  scope .welshReservoirs (.para 4 19) = .qualified ∧ area .welshReservoirs (.para 4 19) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 19) .established = none ∧
  scope .welshReservoirs (.para 4 20) = .whole ∧ area .welshReservoirs (.para 4 20) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 20) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshReservoirs (.para 4 21) = .whole ∧ area .welshReservoirs (.para 4 21) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 21) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 23) = .whole ∧ area .welshReservoirs (.para 4 23) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 23) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 24) = .whole ∧ area .welshReservoirs (.para 4 24) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 24) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 26) = .whole ∧ area .welshReservoirs (.para 4 26) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 26) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 28) = .whole ∧ area .welshReservoirs (.para 4 28) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 28) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 29) = .whole ∧ area .welshReservoirs (.para 4 29) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 29) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 34) = .whole ∧ area .welshReservoirs (.para 4 34) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 34) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 35) = .whole ∧ area .welshReservoirs (.para 4 35) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 35) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 36) = .whole ∧ area .welshReservoirs (.para 4 36) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 36) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) ∧
  scope .welshReservoirs (.para 4 41) = .whole ∧ area .welshReservoirs (.para 4 41) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 41) .established = some (⟨2016, 4, 1, by decide +kernel⟩, .W) := by decide +kernel
example : 
  scope .welshReservoirs (.para 4 22) = .remainder ∧ area .welshReservoirs (.para 4 22) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 22) .established = none ∧
  scope .welshReservoirs (.para 4 25) = .remainder ∧ area .welshReservoirs (.para 4 25) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 25) .established = none ∧
  scope .welshReservoirs (.para 4 27) = .remainder ∧ area .welshReservoirs (.para 4 27) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 27) .established = none ∧
  scope .welshReservoirs (.para 4 33) = .remainder ∧ area .welshReservoirs (.para 4 33) = .W ∧
  originalStart ⟨2016, 1, 26, by decide +kernel⟩ .welshReservoirs (.para 4 33) .established = none := by decide +kernel
-- wsi/2018/557
example : instrument .sustainablePowers = (2018, 557) ∧ day ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers = ⟨2018, 5, 2, by decide +kernel⟩ := by decide +kernel
example : ([⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩, ⟨2018, 5, 2, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers && compare d ⟨2018, 5, 1, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : instrument .sustainableRest = (2018, 557) ∧ day ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest = ⟨2019, 1, 7, by decide +kernel⟩ := by decide +kernel
example : ([⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩, ⟨2019, 1, 7, by decide +kernel⟩] : List Std.Time.PlainDate).all (fun d => d == day ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest && compare d ⟨2018, 5, 1, by decide +kernel⟩ != .lt) = true := by decide +kernel
example : 
  scope .sustainablePowers (.sec 32) = .qualified ∧ area .sustainablePowers (.sec 32) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.sec 32) .established = none ∧
  scope .sustainablePowers (.para 3 1) = .qualified ∧ area .sustainablePowers (.para 3 1) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 1) .established = none ∧
  scope .sustainablePowers (.para 3 2) = .qualified ∧ area .sustainablePowers (.para 3 2) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 2) .established = none ∧
  scope .sustainablePowers (.para 3 3) = .qualified ∧ area .sustainablePowers (.para 3 3) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 3) .established = none ∧
  scope .sustainablePowers (.para 3 4) = .qualified ∧ area .sustainablePowers (.para 3 4) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 4) .established = none ∧
  scope .sustainablePowers (.para 3 5) = .qualified ∧ area .sustainablePowers (.para 3 5) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 5) .established = none ∧
  scope .sustainablePowers (.para 3 6) = .qualified ∧ area .sustainablePowers (.para 3 6) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 6) .established = none ∧
  scope .sustainablePowers (.para 3 7) = .qualified ∧ area .sustainablePowers (.para 3 7) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 7) .established = none ∧
  scope .sustainablePowers (.para 3 8) = .qualified ∧ area .sustainablePowers (.para 3 8) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 8) .established = none ∧
  scope .sustainablePowers (.para 3 9) = .qualified ∧ area .sustainablePowers (.para 3 9) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 9) .established = none := by decide +kernel
example : 
  scope .sustainablePowers (.para 3 10) = .qualified ∧ area .sustainablePowers (.para 3 10) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 10) .established = none ∧
  scope .sustainablePowers (.para 3 11) = .qualified ∧ area .sustainablePowers (.para 3 11) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 11) .established = none ∧
  scope .sustainablePowers (.para 3 12) = .qualified ∧ area .sustainablePowers (.para 3 12) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 12) .established = none ∧
  scope .sustainablePowers (.para 3 13) = .qualified ∧ area .sustainablePowers (.para 3 13) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 13) .established = none ∧
  scope .sustainablePowers (.para 3 14) = .qualified ∧ area .sustainablePowers (.para 3 14) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 14) .established = none ∧
  scope .sustainablePowers (.para 3 15) = .qualified ∧ area .sustainablePowers (.para 3 15) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 15) .established = none ∧
  scope .sustainablePowers (.para 3 16) = .qualified ∧ area .sustainablePowers (.para 3 16) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 16) .established = none ∧
  scope .sustainablePowers (.para 3 17) = .qualified ∧ area .sustainablePowers (.para 3 17) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 17) .established = none ∧
  scope .sustainablePowers (.para 3 18) = .qualified ∧ area .sustainablePowers (.para 3 18) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 18) .established = none ∧
  scope .sustainablePowers (.para 3 19) = .qualified ∧ area .sustainablePowers (.para 3 19) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 19) .established = none := by decide +kernel
example : 
  scope .sustainablePowers (.para 3 20) = .qualified ∧ area .sustainablePowers (.para 3 20) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 20) .established = none ∧
  scope .sustainablePowers (.para 3 21) = .qualified ∧ area .sustainablePowers (.para 3 21) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 21) .established = none ∧
  scope .sustainablePowers (.para 3 22) = .qualified ∧ area .sustainablePowers (.para 3 22) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 22) .established = none ∧
  scope .sustainablePowers (.para 3 23) = .qualified ∧ area .sustainablePowers (.para 3 23) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 23) .established = none ∧
  scope .sustainablePowers (.para 3 24) = .qualified ∧ area .sustainablePowers (.para 3 24) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 24) .established = none ∧
  scope .sustainablePowers (.para 3 25) = .qualified ∧ area .sustainablePowers (.para 3 25) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 25) .established = none ∧
  scope .sustainablePowers (.para 3 26) = .qualified ∧ area .sustainablePowers (.para 3 26) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 26) .established = none ∧
  scope .sustainablePowers (.para 3 27) = .qualified ∧ area .sustainablePowers (.para 3 27) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 27) .established = none ∧
  scope .sustainablePowers (.para 3 28) = .qualified ∧ area .sustainablePowers (.para 3 28) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainablePowers (.para 3 28) .established = none ∧
  scope .sustainableRest (.sec 32) = .remainder ∧ area .sustainableRest (.sec 32) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.sec 32) .established = none := by decide +kernel
example : 
  scope .sustainableRest (.para 3 1) = .remainder ∧ area .sustainableRest (.para 3 1) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 1) .established = none ∧
  scope .sustainableRest (.para 3 2) = .remainder ∧ area .sustainableRest (.para 3 2) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 2) .established = none ∧
  scope .sustainableRest (.para 3 3) = .remainder ∧ area .sustainableRest (.para 3 3) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 3) .established = none ∧
  scope .sustainableRest (.para 3 4) = .remainder ∧ area .sustainableRest (.para 3 4) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 4) .established = none ∧
  scope .sustainableRest (.para 3 5) = .remainder ∧ area .sustainableRest (.para 3 5) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 5) .established = none ∧
  scope .sustainableRest (.para 3 6) = .remainder ∧ area .sustainableRest (.para 3 6) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 6) .established = none ∧
  scope .sustainableRest (.para 3 7) = .remainder ∧ area .sustainableRest (.para 3 7) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 7) .established = none ∧
  scope .sustainableRest (.para 3 8) = .remainder ∧ area .sustainableRest (.para 3 8) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 8) .established = none ∧
  scope .sustainableRest (.para 3 9) = .remainder ∧ area .sustainableRest (.para 3 9) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 9) .established = none ∧
  scope .sustainableRest (.para 3 10) = .remainder ∧ area .sustainableRest (.para 3 10) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 10) .established = none := by decide +kernel
example : 
  scope .sustainableRest (.para 3 11) = .remainder ∧ area .sustainableRest (.para 3 11) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 11) .established = none ∧
  scope .sustainableRest (.para 3 12) = .remainder ∧ area .sustainableRest (.para 3 12) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 12) .established = none ∧
  scope .sustainableRest (.para 3 13) = .remainder ∧ area .sustainableRest (.para 3 13) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 13) .established = none ∧
  scope .sustainableRest (.para 3 14) = .remainder ∧ area .sustainableRest (.para 3 14) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 14) .established = none ∧
  scope .sustainableRest (.para 3 15) = .remainder ∧ area .sustainableRest (.para 3 15) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 15) .established = none ∧
  scope .sustainableRest (.para 3 16) = .remainder ∧ area .sustainableRest (.para 3 16) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 16) .established = none ∧
  scope .sustainableRest (.para 3 17) = .remainder ∧ area .sustainableRest (.para 3 17) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 17) .established = none ∧
  scope .sustainableRest (.para 3 18) = .remainder ∧ area .sustainableRest (.para 3 18) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 18) .established = none ∧
  scope .sustainableRest (.para 3 19) = .remainder ∧ area .sustainableRest (.para 3 19) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 19) .established = none ∧
  scope .sustainableRest (.para 3 20) = .remainder ∧ area .sustainableRest (.para 3 20) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 20) .established = none := by decide +kernel
example : 
  scope .sustainableRest (.para 3 21) = .remainder ∧ area .sustainableRest (.para 3 21) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 21) .established = none ∧
  scope .sustainableRest (.para 3 22) = .remainder ∧ area .sustainableRest (.para 3 22) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 22) .established = none ∧
  scope .sustainableRest (.para 3 23) = .remainder ∧ area .sustainableRest (.para 3 23) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 23) .established = none ∧
  scope .sustainableRest (.para 3 24) = .remainder ∧ area .sustainableRest (.para 3 24) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 24) .established = none ∧
  scope .sustainableRest (.para 3 25) = .remainder ∧ area .sustainableRest (.para 3 25) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 25) .established = none ∧
  scope .sustainableRest (.para 3 26) = .remainder ∧ area .sustainableRest (.para 3 26) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 26) .established = none ∧
  scope .sustainableRest (.para 3 27) = .remainder ∧ area .sustainableRest (.para 3 27) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 27) .established = none ∧
  scope .sustainableRest (.para 3 28) = .remainder ∧ area .sustainableRest (.para 3 28) = .W ∧
  originalStart ⟨2018, 5, 1, by decide +kernel⟩ .sustainableRest (.para 3 28) .established = none := by decide +kernel
example : scope .drainage (.consent 4) = .absent ∧ scope .drainage (.sec 32) = .absent := by decide +kernel
example : scope .october (.sec 46) = .absent ∧ area .october (.sub 46 1) = .S := by decide +kernel
example : scope .agreements (.sec 42) = .qualified ∧ scope .charges (.sec 45) = .qualified := by decide +kernel
example : scope .features (.para 1 17) = .absent ∧ scope .investigations (.para 1 17) = .whole := by decide +kernel
example : scope .sustainableRest (.para 3 29) = .absent ∧ area .sustainableRest (.para 3 28) = .W := by decide +kernel
example : scope .administration (.para 5 6) = .absent ∧ scope .administrationLast (.para 5 5) = .absent := by decide +kernel
example : applicableDay .established (some ⟨2016, 12, 10, by decide +kernel⟩) .ruledOut none = some ⟨2017, 1, 7, by decide +kernel⟩ := by decide +kernel
example : applicableDay .established (some ⟨2016, 12, 10, by decide +kernel⟩) .established (some ⟨2017, 2, 1, by decide +kernel⟩) = some ⟨2017, 2, 1, by decide +kernel⟩ := by decide +kernel
example : applicableDay .established (some ⟨2016, 12, 10, by decide +kernel⟩) .established (some ⟨2017, 5, 1, by decide +kernel⟩) = some cutoff := by decide +kernel
example : applicableDay .established (some ⟨2017, 3, 31, by decide +kernel⟩) .ruledOut none = some cutoff := by decide +kernel
example : applicableDay .established (some ⟨2016, 12, 10, by decide +kernel⟩) .established none = none := by decide +kernel
example : applicableDay .established (some ⟨2016, 12, 10, by decide +kernel⟩) .established (some ⟨2016, 10, 1, by decide +kernel⟩) = none := by decide +kernel
example : applicableDay .established none .ruledOut none = none := by decide +kernel
example : applicableDay .unverified none .unverified none = none := by decide +kernel
example : applicableDay .ruledOut none .unverified none = some ordinary := by decide +kernel
example : localStrategyRequirement .established .established .ruledOut .established = .ruledOut := by decide +kernel
example : localStrategyRequirement .established .ruledOut .ruledOut .established = .established := by decide +kernel
example : localStrategyRequirement .established .ruledOut .established .unverified = .unverified := by decide +kernel
example : substituteStandards .established (some ⟨2012, 9, 30, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = .established := by decide +kernel
example : substituteStandards .established (some ⟨2012, 9, 30, by decide +kernel⟩) (some worksDay) = .ruledOut := by decide +kernel
example : substituteStandards .unverified (some ⟨2012, 9, 30, by decide +kernel⟩) (some ⟨2013, 9, 30, by decide +kernel⟩) = .unverified := by decide +kernel
example : disapplyStandards .established worksDay none = .established := by decide +kernel
example : disapplyStandards .established ⟨2013, 10, 2, by decide +kernel⟩ (some ⟨2013, 9, 30, by decide +kernel⟩) = .established := by decide +kernel
example : disapplyStandards .established ⟨2013, 10, 2, by decide +kernel⟩ (some worksDay) = .ruledOut := by decide +kernel
example : disapplyStandards .established ⟨2013, 10, 2, by decide +kernel⟩ none = .unverified := by decide +kernel
example : 46 + 37 + 60 + 2 + 33 + 3 + 17 + 7 + 34 + 3 + 2 + 1 + 1 + 34 + 58 = 338 := by decide +kernel
