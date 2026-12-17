import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/128/283/139"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/142"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/143"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/144"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/145"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/147"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/148"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/150"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/128/283/158"), none, (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/131/283/0"), (some "296/111/48/287/108/108/253"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/131/283/108"), (some "296/111/48/287/108/108/253"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/127/289/131/283/134"), (some "296/111/48/287/108/108/253"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/127/289/131/283/154"), (some "296/111/48/287/108/108/253"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/0"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/108"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/134"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/154"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/174"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/187"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/130/290/207"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/131/290/0"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/131/290/108"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/131/290/134"), none, (some ⟨2021, 10, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/0"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/108"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/134"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/154"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/174"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/187"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/207"), (some "296/111/170/287/108/253"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/253", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/0", "295/110/135/290/108", "295/110/135/290/134", "295/110/135/290/154", "295/110/135/290/174", "295/110/135/290/187", "295/110/135/290/207"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/225"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/237"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/1"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/19"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/35"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/53"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/66"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/66"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/78"), (some "296/111/170/287/108/258"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/258", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/225", "295/110/135/290/237", "295/110/135/290/1", "295/110/135/290/19", "295/110/135/290/35", "295/110/135/290/53", "295/110/135/290/66", "295/110/135/290/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/78"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/88"), (some "296/111/170/287/108/260"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/260", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/88"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/97"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/97"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/105"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/105"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/106"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/106/0"), (some "296/112/151/287/134"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/106/108"), (some "296/112/151/287/134"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/106/134"), (some "296/112/151/287/134"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/106/154"), (some "296/112/151/287/134"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/106/174"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/106/187"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/109"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/290/109"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/117"), (some "296/111/170/287/134"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/134", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["295/110/135/290/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/117"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/118"), (some "296/110/47/287/108/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/253", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/118"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/118"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/119"), (some "296/110/47/287/108/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/258", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/119"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/123"), (some "296/110/47/287/108/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/123"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/123"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/125"), (some "296/111/170/287/108/262"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/262", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/125"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/125"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/127"), (some "296/110/47/287/108/262"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/110/47/287/108/262", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/135/290/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/127"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/128"), (some "296/111/170/287/108/264"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/264", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/128"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/130"), (some "296/111/170/287/108/266"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/108/266", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/130", "295/110/135/290/131", "295/110/135/290/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/130"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/290/131"), (some "296/111/170/287/108/266"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/266", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/130", "295/110/135/290/131", "295/110/135/290/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/131"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/135"), (some "296/111/170/287/108/266"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/266", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/130", "295/110/135/290/131", "295/110/135/290/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/135"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/139"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/139"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/142"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/142"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/143"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/143"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/290/144"), (some "296/111/170/287/108/268"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/268", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/290/139", "295/110/135/290/142", "295/110/135/290/143", "295/110/135/290/144", "295/110/135/290/145", "295/110/135/290/147", "295/110/135/290/148", "295/110/135/290/150", "295/110/135/290/152", "295/110/135/290/155", "295/110/135/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/290/144"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
