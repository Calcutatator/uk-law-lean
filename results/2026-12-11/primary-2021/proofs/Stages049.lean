import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/1/283/108"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/1/283/134"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/1/283/154"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/1/283/174"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/1/283/187"), (some "295/110/135/290/75/108/269"), (some ⟨2022, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/135/290/75/108/269", ⟨2022, 1, 9, by decide +kernel⟩, ⟨["295/110/135/290/201", "295/110/135/289/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/0"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/108"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/134"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/154"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/174"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/187"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/207"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/19/283/225"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/237"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/1"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/19"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/35"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/53"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/66"), (some "296/111/170/287/154/260"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/154/260", ⟨2022, 5, 1, by decide +kernel⟩, ⟨["295/110/135/289/19"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/19/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/19/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/19/283/66"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/0"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/108"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/134"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/35/283/154"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/174"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/187"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/207"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/225"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/35"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/53"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/66"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/78"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/88"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/97"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/105"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/35/283/106"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/109"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/117"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/118"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/119"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/123"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/125"), (some "296/111/170/287/154/262"), (some ⟨2022, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/127"), (some "295/110/135/290/75"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/35/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/35/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/66"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/78"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/88"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/97"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/105"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/106"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/35/283/109"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/117"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/118"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/119"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/123"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/125"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/237"), (some "295/110/135/290/75/154"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/1"), (some "295/110/135/290/75/154"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/19"), (some "295/110/135/290/75/154"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/53"), (some "296/111/170/287/108/286"), (some ⟨2022, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"296/111/170/287/108/286", ⟨2022, 1, 24, by decide +kernel⟩, ⟨["295/110/135/289/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 1, 24, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/66/283/0"), none, (some ⟨2024, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/66/283/108"), none, (some ⟨2024, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/66/283/134"), (some "296/113/162/287/108/0/264"), (some ⟨2024, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/113/162/287/108/0/264", ⟨2024, 2, 12, by decide +kernel⟩, ⟨["295/110/135/289/66/283/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/66/283/0"), (some "296/112/31/287/108/262"), (some ⟨2023, 11, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/66/283/108"), (some "296/112/31/287/108/262"), (some ⟨2023, 11, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/66/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/66/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/66/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
