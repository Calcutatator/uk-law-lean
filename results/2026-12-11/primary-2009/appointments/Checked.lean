import UKLaw.Legislation.AppointmentChanges2009
open Std.Time UKLaw.Legislation.AppointmentChanges2009
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def cases : List (Order × Nat × PlainDate × PlainDate) := [
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.savingGateway, 2, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 22, by decide +kernel⟩),
  (.education, 3, ⟨2010, 7, 1, by decide +kernel⟩, ⟨2010, 6, 28, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩),
  (.training, 7, ⟨2011, 4, 6, by decide +kernel⟩, ⟨2011, 3, 21, by decide +kernel⟩)
]
example : cases.length = 46 := by decide +kernel
example : cases.all (fun (o,a,start,stop) =>
  decide (withdrawn o a = some stop ∧ outcome o a start snapshot = some .revokedBeforeStart)) =
  true := by decide +kernel
example : outcome .savingGateway 2 march snapshot = some .revokedBeforeStart := by decide +kernel
example : outcome .education 2 july snapshot = none := by decide +kernel
example : capitalListExtension ⟨2011, 11, 1, by decide +kernel⟩ .established = .ruledOut := by decide +kernel
example : reviewDuty .unverified ⟨.established,.established,.established,.established⟩ =
  .unverified := by decide +kernel
example : ([122, 24, 5, 24, 14, 1, 14, 25, 1, 6, 19, 1, 1, 7, 5, 2, 3, 2, 3, 3, 92, 82, 1, 2, 4, 5, 20, 119, 1, 41, 1, 1, 7, 1, 2, 6, 9, 55, 10, 2, 22, 12, 15, 2, 204, 39, 15, 16, 5, 34, 9, 74, 277, 6, 250, 7, 21, 169, 59, 1, 1, 76, 2, 1, 1, 22, 1, 16, 5, 1, 1, 1, 2, 18, 6, 6, 1, 3, 18, 9, 42, 24, 1, 53, 283, 22, 24, 18, 3, 69, 5, 1, 3, 1, 8, 1, 84, 15, 146, 36, 21, 5, 28, 3, 7, 4, 3, 1, 1, 1, 17, 1, 8, 1, 26, 6, 1, 1, 27, 2, 2, 1, 2, 2, 1, 4, 137, 2, 6, 45, 1, 1, 1, 11, 10, 1, 1, 6, 3, 7, 3, 2, 1, 3, 2, 124, 4, 2, 2, 1, 6, 4, 1, 4, 2, 12, 16, 2, 12, 12, 22, 4, 1, 4, 9, 4, 79, 45, 2, 3, 49, 1, 5, 1, 4, 4, 4, 4, 70, 4, 5, 2, 4, 4, 4, 29, 1, 2, 2, 4, 4, 17, 43, 98, 8, 11, 20, 7, 1, 1, 8, 2, 1, 1, 8, 32, 18, 26, 1, 17, 11, 58, 1] : List Nat).sum = 4403 := by decide +kernel
example : ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 5, 30, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 30, 0, 0, 0, 3, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 0, 0, 13, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0] : List Nat).sum = 352 := by decide +kernel
example : ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] : List Nat).sum = 213 := by decide +kernel
example : ([56, 296] : List Nat).sum = 352 := by decide +kernel
