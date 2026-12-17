import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/455/0/449/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/332"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/353"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/372"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/396"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/1"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/21"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/42"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/62"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/80"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/91"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/102"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/455/0/449/113"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/0"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/150"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/256"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/293"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/332"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/353"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/372"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/150/449/396"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/0"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/150"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/455/256/449/256"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/293"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/332"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/353"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/372"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/256/449/396"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/293/449/0"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/293/449/256"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/293/449/293"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/293/449/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/293/449/332"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/455/293/449/353"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/396"), (some "446/165/24/425/150"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/165/24/425/150", ⟨2026, 7, 1, by decide +kernel⟩, ⟨["445/154/80/456/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/0"), (some "446/159/0/425/150/422"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/422", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/150"), (some "446/159/0/425/150/427"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/427", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/256"), (some "446/159/0/425/150/429"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/429", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/293"), (some "446/160/223/425/150/422"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/422", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/312"), (some "446/159/0/425/150/430"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/430", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/332"), (some "446/159/0/425/150/431"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/431", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/353"), (some "446/160/223/425/150/427"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/427", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/353"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/396"), (some "446/159/0/425/150/432"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/432", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/396"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/21"), (some "446/159/0/425/150/433"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/433", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/21"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/456/42"), (some "446/159/0/425/150/434"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/434", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/62"), (some "446/155/149/425/150/0"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/149/425/150/0", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/62", "445/154/91/456/80", "445/154/91/456/91", "445/154/91/456/102", "445/154/91/456/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/80"), (some "446/155/149/425/150/0"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/149/425/150/0", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/62", "445/154/91/456/80", "445/154/91/456/91", "445/154/91/456/102", "445/154/91/456/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/91"), (some "446/155/149/425/150/0"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/149/425/150/0", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/62", "445/154/91/456/80", "445/154/91/456/91", "445/154/91/456/102", "445/154/91/456/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/102"), (some "446/155/149/425/150/0"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/149/425/150/0", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/62", "445/154/91/456/80", "445/154/91/456/91", "445/154/91/456/102", "445/154/91/456/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/113"), (some "446/155/149/425/150/0"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/149/425/150/0", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/62", "445/154/91/456/80", "445/154/91/456/91", "445/154/91/456/102", "445/154/91/456/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/126"), (some "446/160/223/425/150/429"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/429", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/151"), (some "446/160/223/425/150/430"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/430", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/151"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/173"), (some "446/160/223/425/150/431"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/431", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/173"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/184"), (some "446/156/370/425/150/0"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/370/425/150/0", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["445/154/91/456/184"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/195"), (some "446/159/0/425/150/435"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/435", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/207"), (some "446/160/223/425/150/432"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/160/223/425/150/432", ⟨2021, 9, 20, by decide +kernel⟩, ⟨["445/154/91/456/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 20, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/456/219"), (some "446/159/0/425/150/440"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/440", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/234"), (some "446/159/0/425/150/441"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/441", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/456/238"), (some "446/160/223/425/150/433"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/91/456/238"), (some "446/159/0/425/150/442"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/159/0/425/150/442", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/456/238"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/91/456/238"), (some "446/156/370/425/150/150"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/156/370/425/150/150", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["445/154/91/456/238", "445/154/91/455/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/91/456/238"), (some "446/155/149/425/150/150"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/155/149/425/150/150", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/238", "445/154/91/455/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/91/455/0/449/0"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/0/449/150"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/0/449/256"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/0/449/293"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/0/449/312"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/0/449/332"), (some "446/159/0/425/150/443"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/443", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/455/150/449/0"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/150"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/256"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/293"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/312"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/332"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/353"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/372"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/396"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/1"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/21"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/42"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/455/150/449/62"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/80"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/91"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/102"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/113"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/126"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/138"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/151"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/173"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/184"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/195"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/207"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
