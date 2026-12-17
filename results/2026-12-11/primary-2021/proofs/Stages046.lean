import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/108"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/134"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/154"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/174"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/187"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/207"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/225"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/237"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/1"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/19"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/35"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/53"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/66"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/78"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/88"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/97/0"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/108"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/134"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/154"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/174"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/187"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/97/207"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/105"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/106"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/109"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/117"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/118"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/119"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/123"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/125"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/127"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/128"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/130"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/131"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/135"), (some "280/111/179/255/108/0/253"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"280/111/179/255/108/0/253", ⟨2022, 2, 28, by decide +kernel⟩, ⟨["295/110/135/290/171", "295/110/135/289/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/134/283/0"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/108"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/134"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/154"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/174"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/187"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/207"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/225"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/237"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/1"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/19"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/35"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/53"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/66"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/78"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/88"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/97"), none, none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/105"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/106"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/109"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/117"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/118"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/119"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/123"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/125"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/134/283/127"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/128"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/130"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/131"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/134/283/135"), none, none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/0"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/108"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/134"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/154"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/174"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/187"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/207"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/154/283/225"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/237"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/1"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/19"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/35"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/53"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/66"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/78"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/88"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/97"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/105"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/106"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/154/283/109"), (some "291/111/138/287/108/260"), (some ⟨2022, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"291/111/138/287/108/260", ⟨2022, 11, 9, by decide +kernel⟩, ⟨["295/110/135/289/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/154/283/0"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/108"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/134"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/154"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/174"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/187"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/207"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/225"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/237"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/1"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/154/283/19"), none, (some ⟨2022, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
