import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/289/0/283/108"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/134"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/154"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/174"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/187"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/207"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/225"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/237"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/0"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/108"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/134"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/154"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/289/0/283/174"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/187"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/207"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/225"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/237"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/0"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/108"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/134"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/154"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/174"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/187"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/207"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/289/0/283/225"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/237"), (some "300/111/200/255/207/266"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/0"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/108"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/134"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/154"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/174"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/187"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/207"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/225"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/237"), (some "300/111/200/255/225/260"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/0"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/289/0/283/108"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/134"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/154"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/174"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/187"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/207"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/225"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/289/0/283/237"), (some "300/111/200/255/237/264"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/0"), (some "300/111/35/255/108/253"), (some ⟨2022, 1, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/0"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/108"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/134"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/183/154"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/174"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183/187"), (some "300/111/35/255/134/253"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/184/0"), (some "300/111/35/255/108/258"), (some ⟨2022, 1, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/184/0"), (some "300/111/35/255/134/258"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/184/108"), (some "300/111/35/255/134/258"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/184/134"), (some "300/111/35/255/134/258"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/0"), (some "300/110/13/255/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/13/255/108", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/0", "256/110/154/290/108", "256/110/154/290/134", "256/110/154/290/154", "256/110/154/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/108"), (some "300/110/13/255/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/13/255/108", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/0", "256/110/154/290/108", "256/110/154/290/134", "256/110/154/290/154", "256/110/154/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/134"), (some "300/110/13/255/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/13/255/108", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/0", "256/110/154/290/108", "256/110/154/290/134", "256/110/154/290/154", "256/110/154/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/154"), (some "300/110/13/255/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/13/255/108", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/0", "256/110/154/290/108", "256/110/154/290/134", "256/110/154/290/154", "256/110/154/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 29, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/174"), (some "300/110/13/255/108"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/110/13/255/108", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/0", "256/110/154/290/108", "256/110/154/290/134", "256/110/154/290/154", "256/110/154/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 29, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/187"), (some "300/110/13/255/134"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/110/13/255/134", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/187", "256/110/154/290/207"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/154/290/207"), (some "300/110/13/255/134"), (some ⟨2021, 9, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/110/13/255/134", ⟨2021, 9, 29, by decide +kernel⟩, ⟨["256/110/154/290/187", "256/110/154/290/207"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/154/290/225"), (some "300/110/13/255/154"), (some ⟨2021, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/110/13/255/154", ⟨2021, 11, 23, by decide +kernel⟩, ⟨["256/110/154/290/225"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "257/110/0/290/0"), (some "291/111/116/287/108/253"), (some ⟨2022, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/111/116/287/108/253", ⟨2022, 8, 15, by decide +kernel⟩, ⟨["257/110/0/290/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/108"), (some "291/111/116/287/108/258"), (some ⟨2022, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/111/116/287/108/258", ⟨2022, 8, 15, by decide +kernel⟩, ⟨["257/110/0/290/108"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/134"), (some "291/111/116/287/108/260"), (some ⟨2022, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/111/116/287/108/260", ⟨2022, 8, 15, by decide +kernel⟩, ⟨["257/110/0/290/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/154"), (some "291/111/116/287/108/262"), (some ⟨2022, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/111/116/287/108/262", ⟨2022, 8, 15, by decide +kernel⟩, ⟨["257/110/0/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/225"), (some "291/111/116/287/108/264"), (some ⟨2022, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/111/116/287/108/264", ⟨2022, 8, 15, by decide +kernel⟩, ⟨["257/110/0/290/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/174"), (some "291/110/8/287/108/253"), (some ⟨2021, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/110/8/287/108/253", ⟨2021, 3, 18, by decide +kernel⟩, ⟨["257/110/0/290/174"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 18, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/187"), (some "291/110/8/287/108/258"), (some ⟨2021, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/110/8/287/108/258", ⟨2021, 3, 18, by decide +kernel⟩, ⟨["257/110/0/290/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 18, by decide +kernel⟩], 1),
  (⟨(some "257/110/0/290/207"), (some "291/110/8/287/108/260"), (some ⟨2021, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"291/110/8/287/108/260", ⟨2021, 3, 18, by decide +kernel⟩, ⟨["257/110/0/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 18, by decide +kernel⟩], 1),
  (⟨(some "257/110/134/290/0"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/134/290/108"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/134"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/154"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/174"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/187"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/207"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/225"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/237"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/1"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/19"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/35"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/53"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "257/110/134/290/66"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/78"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/290/88"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/289/283/0"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/289/283/108"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/289/283/134"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/289/283/154"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/134/289/283/174"), (some "291/111/123/287/108"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/108"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/134"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/154"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "257/110/154/290/174"), none, (some ⟨2021, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
