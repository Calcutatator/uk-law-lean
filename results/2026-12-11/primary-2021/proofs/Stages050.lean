import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/78/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/78/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/0"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/88/283/108"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/88/283/134"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/154"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/174"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/187"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/207"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/88/283/225"), (some "296/111/45/287/108/262"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/45/287/108/262", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["295/110/135/289/88"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 1, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/88/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/88/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/0"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/108"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/134"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/154"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/97/283/174"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/187"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/207"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/225"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/237"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/1"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/19"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/35"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/53"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/66"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/78"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/88"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/97/283/97"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/105"), none, (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/97/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/97/283/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/66"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/78"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/88"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/97"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/97/283/105"), (some "295/110/135/290/75/134"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/0"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/108"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/134"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/154"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/105/283/174"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/187"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/207"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/225"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/237"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/1"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/19"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/35"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/53"), (some "296/111/170/287/174/258"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/258", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/105/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/105/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/105/283/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/0"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/108"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/106/283/134"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/154"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/174"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/187"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/207"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/225"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/237"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/1"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/19"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/35"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/53"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/66"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
