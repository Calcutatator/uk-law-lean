import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/332/456/0"), (some "446/154/269/425/150/422"), (some ⟨2016, 9, 19, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/332/456/150"), (some "446/154/269/425/293"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/269/425/293", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["445/154/332/456/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/332/456/256"), (some "446/154/269/425/150/427"), (some ⟨2016, 9, 19, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/332/456/293"), (some "446/154/269/425/256/422"), (some ⟨2016, 9, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/269/425/256/422", ⟨2016, 9, 19, by decide +kernel⟩, ⟨["445/154/332/456/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 19, by decide +kernel⟩], 1),
  (⟨(some "445/154/332/455"), (some "446/154/269/425/256/427"), (some ⟨2016, 9, 19, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/372/456/0"), (some "446/159/261/425/150"), (some ⟨2020, 12, 18, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/372/456/332"), (some "446/154/265/425/150"), (some ⟨2016, 9, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/265/425/150", ⟨2016, 9, 30, by decide +kernel⟩, ⟨["445/154/372/456/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "445/154/21/456/207"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/1"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/332"), none, (some ⟨2020, 11, 9, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/256"), none, (some ⟨2016, 11, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/293"), none, (some ⟨2016, 11, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/21/456/173"), none, (some ⟨2016, 11, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/102"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "445/154/21/456/113/256"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/126"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/138"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/207"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/456/219"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/42"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/62"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/80"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/91"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/21/455/0/449/102"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/113"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/126"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/0/449/151"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/21/455/150"), none, (some ⟨2026, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/62/456/91"), (some "446/154/270/425/150"), (some ⟨2016, 10, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/62/456/102"), (some "446/154/270/425/150"), (some ⟨2016, 10, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/62/456/234/150"), (some "446/154/270/425/150"), (some ⟨2016, 10, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/62/455/256"), (some "446/154/270/425/150"), (some ⟨2016, 10, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/62/456/353"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/372"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/396"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/62/456/1"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/21"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/42"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/62"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/62/456/80"), (some "446/154/176/425/150"), (some ⟨2016, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/176/425/150", ⟨2016, 5, 1, by decide +kernel⟩, ⟨["445/154/62/456/353", "445/154/62/456/372", "445/154/62/456/396", "445/154/62/456/1", "445/154/62/456/21", "445/154/62/456/42", "445/154/62/456/62", "445/154/62/456/80"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/80/456/0"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/150"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/256"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/293"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/312"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/332"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/353"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/456/372"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/1"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/21"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/42"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/62"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/80"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/91"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/102"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/113"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/126"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "445/154/80/456/151"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/456/173"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/184"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/195"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/207"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/219"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/234"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/238"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/247"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/250"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/257"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/262"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/263"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/456/268"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/272"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/275"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/278"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/280"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/289"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/294"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/295"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/296"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/300"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/302"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/303"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/80/456/305"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/308"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/310"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/311"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/315"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/316"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/317"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/456/318"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/0"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/150"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/256"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/80/455/0/449/293"), (some "446/164/84/425/150/0"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
