import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/290/245/187"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/246/174"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/250"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/5"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/6"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/290/12"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/0"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/108"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/134"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/154"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/174"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/187"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/289/0/283/207"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/225"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/237"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/1"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/19"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/35"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/53"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/66"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/78"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/88"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/97"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/105"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/289/0/283/106"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/109"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/117"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/118"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/119"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/0/283/123"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/0"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/108"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/134"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/154"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/174"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/78/289/108/283/187"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/78/289/108/283/207"), none, (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/88/290/108"), (some "291/114/156/287/108/253"), (some ⟨2026, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"291/114/156/287/108/253", ⟨2026, 8, 1, by decide +kernel⟩, ⟨["257/110/88/290/108", "257/110/88/290/134"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "257/110/88/290/134"), (some "291/114/156/287/108/253"), (some ⟨2026, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"291/114/156/287/108/253", ⟨2026, 8, 1, by decide +kernel⟩, ⟨["257/110/88/290/108", "257/110/88/290/134"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "257/110/88/290/118"), (some "291/114/156/287/108/258"), (some ⟨2026, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/114/156/287/108/258", ⟨2026, 8, 1, by decide +kernel⟩, ⟨["257/110/88/290/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/290/0"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/108"), (some "291/113/24/287/108/253"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/253", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/290/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/290/187"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/207"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/225"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/237"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/1"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/19"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/97/290/35"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/53"), (some "291/113/24/287/108/258"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/258", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/290/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/290/66"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/78"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/88"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/97"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/105"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/290/106"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/0"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/108"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/134"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/154"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/97/289/0/283/174"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/187"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/0/283/207"), (some "291/113/61/287/108"), (some ⟨2024, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/97/289/108/283/0"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/108"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/134"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/154"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/174"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/187"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/207"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/225"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/237"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/97/289/108/283/1"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/19"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/35"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/53"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/66"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/78"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/88"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/97"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/105"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/106"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/109"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/117"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/97/289/108/283/118"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/119"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/123"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/97/289/108/283/125"), (some "291/113/24/287/108/260"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/113/24/287/108/260", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["257/110/97/289/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "257/110/109/290/0"), (some "257/110/109/290/134/0"), (some ⟨2021, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"257/110/109/290/134/0", ⟨2021, 11, 16, by decide +kernel⟩, ⟨["257/110/109/290/134", "257/110/109/290/0", "257/110/109/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 16, by decide +kernel⟩], 1),
  (⟨(some "257/110/109/290/108"), (some "257/110/109/290/134/108"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "257/110/109/290/134"), (some "257/110/109/290/134/0"), (some ⟨2021, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"257/110/109/290/134/0", ⟨2021, 11, 16, by decide +kernel⟩, ⟨["257/110/109/290/134", "257/110/109/290/0", "257/110/109/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 16, by decide +kernel⟩], 1),
  (⟨(some "257/110/109/290/154"), (some "257/110/109/290/134/0"), (some ⟨2021, 11, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"257/110/109/290/134/0", ⟨2021, 11, 16, by decide +kernel⟩, ⟨["257/110/109/290/134", "257/110/109/290/0", "257/110/109/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 16, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/148"), (some "280/111/126/255/108"), (some ⟨2022, 11, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/126/255/108", ⟨2022, 11, 28, by decide +kernel⟩, ⟨["279/110/108/290/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/130"), (some "280/111/186/255/108/253"), (some ⟨2022, 2, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/186/255/108/253", ⟨2022, 2, 22, by decide +kernel⟩, ⟨["279/110/108/290/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 22, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/0"), (some "280/111/184/255/108/253"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/253", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1),
  (⟨(some "279/110/108/290/108"), (some "280/111/184/255/108/258"), (some ⟨2022, 2, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/184/255/108/258", ⟨2022, 2, 21, by decide +kernel⟩, ⟨["279/110/108/290/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 21, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
