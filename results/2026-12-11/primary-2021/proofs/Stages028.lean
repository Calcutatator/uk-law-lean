import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/35/289/225/283/154"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/174"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/187"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/207"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/225"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/237"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/1"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/19"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/225/283/35"), (some "296/110/214/287/108/275"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/35/289/1/283/0"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/108"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/134"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/35/289/1/283/154"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/174"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/187"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/207"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/225"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/237"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/1"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/19"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/35"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/35/289/1/283/53"), (some "296/110/214/287/108/276"), (some ⟨2021, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"296/110/214/287/108/276", ⟨2021, 6, 29, by decide +kernel⟩, ⟨["295/110/35/289/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/66/290/0"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/108"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/66/290/134"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/154"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/174"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/237"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/1"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/35"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/0"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/108"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/134"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/154"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/174"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/187"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/66/289/283/207"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/225"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/237"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/1"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/289/283/19"), none, (some ⟨2022, 7, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/66/290/187"), (some "296/112/10/287/108/253"), (some ⟨2023, 10, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/112/10/287/108/253", ⟨2023, 10, 2, by decide +kernel⟩, ⟨["295/110/66/290/187"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 10, 2, by decide +kernel⟩], 1),
  (⟨(some "295/110/66/290/207"), (some "296/112/10/287/108/258"), (some ⟨2023, 10, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/112/10/287/108/258", ⟨2023, 10, 2, by decide +kernel⟩, ⟨["295/110/66/290/207"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 10, 2, by decide +kernel⟩], 1),
  (⟨(some "295/110/66/290/225"), (some "296/112/10/287/108/260"), (some ⟨2023, 10, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/112/10/287/108/260", ⟨2023, 10, 2, by decide +kernel⟩, ⟨["295/110/66/290/225"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 10, 2, by decide +kernel⟩], 1),
  (⟨(some "295/110/97/290/118"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/119"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/123"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/125"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/290/127"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/128"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/130"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/131"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/135"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/139"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/142"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/143"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/144"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/145"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/147"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/148"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/290/150"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/152"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/155"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/158"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/160"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/161"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/162"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/165"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/167"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/168"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/170"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/171"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/290/175"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/176"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/177"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/178"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/179"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/183"), none, (some ⟨2025, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/205"), (some "296/112/157/287/108/253"), (some ⟨2023, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/112/157/287/108/253", ⟨2023, 4, 5, by decide +kernel⟩, ⟨["295/110/97/290/205"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/97/290/218"), (some "296/112/157/287/108/258"), (some ⟨2023, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/112/157/287/108/258", ⟨2023, 4, 5, by decide +kernel⟩, ⟨["295/110/97/290/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "295/110/97/290/228"), (some "296/112/157/287/108/260"), (some ⟨2023, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/112/157/287/108/260", ⟨2023, 4, 5, by decide +kernel⟩, ⟨["295/110/97/290/228"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "295/110/97/290/199"), none, (some ⟨2022, 7, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/201"), none, (some ⟨2022, 7, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/192"), none, (some ⟨2022, 5, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/97/290/198"), none, (some ⟨2022, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/202"), none, (some ⟨2022, 5, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/290/208"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/0"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/108"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/134"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/154"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/174"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/187"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/207"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/225"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/97/289/108/283/237"), none, (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
