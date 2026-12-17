import UKLaw.Legislation.RemunerationBoard2010
open UKLaw.Legislation.RemunerationBoard2010
private def approved : Std.Time.PlainDate := ⟨2010, 7, 21, by decide +kernel⟩
private def record : Notice :=
  ⟨⟨2010, 9, 23, by decide +kernel⟩, .established, .established, .established, .established⟩
set_option maxHeartbeats 0
theorem noticeAndApproval :
  start approved (some record) 1 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 1 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 4 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 4 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 5 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 5 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 6 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 6 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 7 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 7 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 8 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 8 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 9 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 9 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 12 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 12 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 17 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 17 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 18 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 18 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 20 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved none 20 = some ⟨2010, 7, 22, by decide +kernel⟩ ∧
  start approved (some record) 2 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 2 = none ∧
  start approved (some record) 3 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 3 = none ∧
  start approved (some record) 10 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 10 = none ∧
  start approved (some record) 11 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 11 = none ∧
  start approved (some record) 13 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 13 = none ∧
  start approved (some record) 14 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 14 = none ∧
  start approved (some record) 15 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 15 = none ∧
  start approved (some record) 16 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 16 = none ∧
  start approved (some record) 19 = some ⟨2010, 9, 24, by decide +kernel⟩ ∧
  start approved none 19 = none ∧
  start approved (some { record with chairAndFourOthersNamed := .unverified }) 13 = none ∧
  start approved (some record) 21 = none := by decide +kernel
