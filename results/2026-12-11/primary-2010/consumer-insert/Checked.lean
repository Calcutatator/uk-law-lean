import UKLaw.Legislation.ConsumerInsert2010
open UKLaw UKLaw.Legislation.ConsumerInsert2010 Std.Time
open Finding

private def instant : CivilInstant := ⟨⟨2020, 12, 31, by decide +kernel⟩, 82800⟩
private def bound := deferredStart established established established instant
private def samples : List (PlainDate × Bool) := [
  (⟨2010, 4, 8, by decide +kernel⟩, true),
  (⟨2013, 12, 31, by decide +kernel⟩, true),
  (⟨2014, 1, 1, by decide +kernel⟩, true),
  (⟨2020, 12, 30, by decide +kernel⟩, true),
  (⟨2021, 1, 1, by decide +kernel⟩, false),
  (⟨2026, 12, 11, by decide +kernel⟩, false)
]
example : compare (⟨2019, 3, 22, by decide +kernel⟩ : PlainDate)
    ⟨2020, 1, 31, by decide +kernel⟩ = .lt := by decide +kernel
example : (samples.head?).map Prod.fst = some ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : samples.all (fun (day, present) =>
    (compare day ⟨2010, 4, 8, by decide +kernel⟩ != .lt) &&
    ((omissionReached (.beginningOfDay day) bound == .ruledOut) == present)) = true := by decide +kernel
example : omissionReached ⟨instant.day, 82799⟩ bound = .ruledOut := by decide +kernel
example : omissionReached ⟨instant.day, 82800⟩ bound = .established := by decide +kernel
example : omissionReached instant (deferredStart established established unverified instant)
    = .unverified := rfl
example : locate true false = .amendingOnly := rfl
example : locate false true = .receivingOnly := rfl

private def supplied : Service :=
  ⟨established, established, unverified, unverified, unverified, ruledOut⟩
private def beneficiary : Connection :=
  ⟨ruledOut, established, ruledOut, ruledOut, ruledOut, ruledOut⟩
example : originalA established unverified [(supplied, beneficiary)] = .established := rfl
example : originalA established established [] = .ruledOut := rfl
example : originalA established unverified [] = .unverified := rfl
example : originalB established established (definition established [(supplied, beneficiary)])
    = .established := rfl
example : originalB established ruledOut established = .ruledOut := rfl
example : creditInstitution ruledOut established ruledOut = .ruledOut := rfl
example : creditInstitution ruledOut established established = .established := rfl
example : creditInstitution ruledOut unverified established = .unverified := rfl
