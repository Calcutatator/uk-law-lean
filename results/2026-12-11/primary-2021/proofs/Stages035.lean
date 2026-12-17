import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/125/289/0/283/35"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/0"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/108"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/134"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/154"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/174"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/187"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/207"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/225"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/237"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/1"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/125/289/108/283/19"), none, (some ⟨2022, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/125/290/134"), (some "296/110/221/287/108/253"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/253", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/134", "295/110/125/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/154"), (some "296/110/221/287/108/253"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/253", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/134", "295/110/125/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/108"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/134"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/154"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/174"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/187"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/207"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/187/225"), (some "296/110/221/287/108/258"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/258", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/187/108", "295/110/125/290/187/134", "295/110/125/290/187/154", "295/110/125/290/187/174", "295/110/125/290/187/187", "295/110/125/290/187/207", "295/110/125/290/187/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/158/237"), (some "296/110/221/287/108/260"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/260", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/158/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/178/108"), (some "296/110/221/287/108/262"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/262", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/178/108", "295/110/125/290/178/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/125/290/178/134"), (some "296/110/221/287/108/262"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/221/287/108/262", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/178/108", "295/110/125/290/178/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/125/290/186"), (some "296/110/221/287/108/264"), (some ⟨2021, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"296/110/221/287/108/264", ⟨2021, 7, 1, by decide +kernel⟩, ⟨["295/110/125/290/186"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/127/289/123/283/125"), (some "296/115/149/287/134/0"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/123/283/127"), (some "296/115/149/287/134/0"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/123/283/125"), (some "296/113/163/287/108/0"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/123/283/127"), (some "296/113/163/287/108/0"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/123/283/125"), (some "296/111/49/287/108/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/123/283/127"), (some "296/111/49/287/108/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/160"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/160"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/161"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/161"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/162"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/290/162"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/165"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/165"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/167"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/167"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/168"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/168"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/170"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/170"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/171"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/171"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/175"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/290/175"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/176"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/176"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/177"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/177"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/178"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/178"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/179"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/179"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/181"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/181"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/183"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/290/183"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/184"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/184"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/185"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/185"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/186"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/186"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/188"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/188"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/190"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/190"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/192"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/290/192"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/196"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/196"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/198"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/198"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/199"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/199"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/201"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/201"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/202"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/202"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/205/0"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/290/205/108"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/205/154"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/205/134"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/206"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/206"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/208"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/208"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/209"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/209"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/210"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/210"), (some "296/110/68/287/154"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/290/211"), (some "296/110/68/287/134"), (some ⟨2021, 12, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
