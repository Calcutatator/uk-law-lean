import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/106/283/78"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/88"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/97"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/105"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/106"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/109"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/117"), (some "296/111/170/287/174/260"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/260", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/106/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/106/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/53"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/66"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/78"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/88"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/97"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/106/283/105"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/106"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/109"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/106/283/117"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/0"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/108"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/134"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/154"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/174"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/187"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/207"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/225"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/109/283/237"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/1"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/19"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/35"), (some "296/111/170/287/174/262"), (some ⟨2022, 9, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/111/170/287/174/262", ⟨2022, 9, 30, by decide +kernel⟩, ⟨["295/110/135/289/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/109/283/0"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/108"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/134"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/154"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/174"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/187"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/207"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/225"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/109/283/237"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/1"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/19"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/109/283/35"), (some "295/110/135/290/75/134"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/0"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/108"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/134"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/154"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/174"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/187"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/207"), (some "280/111/179/255/108/0/282"), (some ⟨2022, 2, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/117/283/0"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/117/283/108"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/134"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/154"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/174"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/187"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/117/283/207"), (some "295/110/135/290/75/0/258"), (some ⟨2021, 11, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"295/110/135/290/75/0/258", ⟨2021, 11, 9, by decide +kernel⟩, ⟨["295/110/135/290/69", "295/110/135/290/70", "295/110/135/290/71", "295/110/135/290/72", "295/110/135/290/73", "295/110/135/290/74", "295/110/135/290/75", "295/110/135/290/76", "295/110/135/290/77"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/211/262"), (some "300/114/172/287/108/253"), (some ⟨2025, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/114/172/287/108/253", ⟨2025, 4, 16, by decide +kernel⟩, ⟨["295/110/135/290/211/262"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/222"), (some "300/114/103/287/134"), (some ⟨2025, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"300/114/103/287/134", ⟨2025, 3, 1, by decide +kernel⟩, ⟨["295/110/135/290/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/250"), (some "296/114/164/287/108/0/253"), (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"296/114/164/287/108/0/253", ⟨2025, 5, 1, by decide +kernel⟩, ⟨["295/110/135/290/250"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/290/252"), (some "296/115/173/287/108/253"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/253", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/290/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/35/283/237"), (some "300/114/172/287/108/258"), (some ⟨2025, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/114/172/287/108/258", ⟨2025, 4, 16, by decide +kernel⟩, ⟨["295/110/135/289/35/284/108", "295/110/135/289/35/283/237", "295/110/135/289/35/283/1", "295/110/135/289/35/283/19"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/35/283/1"), (some "300/114/172/287/108/258"), (some ⟨2025, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/114/172/287/108/258", ⟨2025, 4, 16, by decide +kernel⟩, ⟨["295/110/135/289/35/284/108", "295/110/135/289/35/283/237", "295/110/135/289/35/283/1", "295/110/135/289/35/283/19"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/135/289/35/283/19"), (some "300/114/172/287/108/258"), (some ⟨2025, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/114/172/287/108/258", ⟨2025, 4, 16, by decide +kernel⟩, ⟨["295/110/135/289/35/284/108", "295/110/135/289/35/283/237", "295/110/135/289/35/283/1", "295/110/135/289/35/283/19"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/135/289/66/283/0"), none, (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/66/283/108"), none, (some ⟨2025, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/135/289/78/283/0"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/108"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/134"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/154"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/174"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/187"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/207"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/225"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "295/110/135/289/78/283/237"), (some "296/115/173/287/108/258"), (some ⟨2026, 5, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"296/115/173/287/108/258", ⟨2026, 5, 7, by decide +kernel⟩, ⟨["295/110/135/289/78"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 5, 7, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/139/290/0"), (some "296/111/243/287/108/253"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/108"), (some "296/111/243/287/108/253"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/134"), (some "296/111/243/287/108/253"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/154"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/174"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/187"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/207"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/225"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/237"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/1"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/19"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/35"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
