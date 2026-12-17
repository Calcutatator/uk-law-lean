import UKLaw.Interpretation.InstrumentEffects

open Std.Time UKLaw.Interpretation.InstrumentEffects
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def items : List ItemEvidence := [
  ⟨true, 0, [], none, none⟩,
  ⟨true, 0, [], none, none⟩,
  ⟨true, 0, [], none, none⟩
]

example : items.map (readItem auditDay) = [
  ⟨true, false, false, false, .unverified⟩,
  ⟨true, false, false, false, .unverified⟩,
  ⟨true, false, false, false, .unverified⟩
] := by decide +kernel

example : (items.map ItemEvidence.incomingCount).sum = 0 := by decide +kernel
