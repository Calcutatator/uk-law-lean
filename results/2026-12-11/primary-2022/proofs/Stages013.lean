import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/79/405/61"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/79/405/104"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/93/405/0"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/148"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/225"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/241"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/258"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/281"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/300"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/316"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/331"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/1"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/93/405/22"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/41"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/61"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/79"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/93"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/93/405/104"), (some "389/153/93/405/93"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/93/405/93", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["389/153/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/104/405/0"), (some "389/153/104/405/148/148"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/104/405/148/148", ⟨2022, 4, 27, by decide +kernel⟩, ⟨["389/153/104"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/104/405/148"), (some "389/153/104/405/148/148"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/104/405/148/148", ⟨2022, 4, 27, by decide +kernel⟩, ⟨["389/153/104"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/0"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/148"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/225"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/241"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/115/405/258"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/281"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/281"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/300"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/300"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/316"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/316"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/331"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/331"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/1"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/1"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/22"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/115/405/22"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/41"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/41"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/61"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/61"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/79"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/79"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/93"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/93"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/104"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1),
  (⟨(some "389/153/115/405/104"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/115"), (some "390/154/120/357/148"), (some ⟨2023, 10, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/120/357/148", ⟨2023, 10, 19, by decide +kernel⟩, ⟨["389/153/115/405/281", "389/153/115/405/300", "389/153/115/405/316", "389/153/115/405/331", "389/153/115/405/1", "389/153/115/405/22", "389/153/115/405/41", "389/153/115/405/61", "389/153/115/405/79", "389/153/115/405/93", "389/153/115/405/104", "389/153/115/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 19, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/115/405/115"), (some "389/153/115/405/176/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/115/405/126"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/137"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/149"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/165"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/176"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/115/405/187"), (some "389/153/115/405/176/0"), (some ⟨2022, 4, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/0"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/148"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/225"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/241"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/258"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/281"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/300"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/316"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/331"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/1"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/22"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/41"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/61"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/79"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/93"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/104"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/115"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/126"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/137"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/149"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/165"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/176"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/187"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/198"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/209"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/218"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/219"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/221"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/223"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/226"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/227"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/228"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/229"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/230"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/231"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/232"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/234"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/237"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/240"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/242"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/243"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
