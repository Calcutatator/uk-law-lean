import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/139/290/53"), (some "296/111/243/287/108/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/123"), (some "296/111/243/287/108/260"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/125/108"), (some "296/111/243/287/108/262"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/0"), (some "295/110/139/290/130/0/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/108"), (some "295/110/139/290/130/0/253"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/134"), (some "295/110/139/290/130/0/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/154"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/174"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/187"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/207"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/225"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/237"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/139/290/1"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/19"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/35"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/53"), (some "295/110/139/290/130"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "295/110/139/290/66"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/78"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/88"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/97"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/105"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/106"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/109"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/117"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/139/290/118"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/119"), (some "295/110/139/290/130/0/260"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/260", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/66", "295/110/139/290/78", "295/110/139/290/88", "295/110/139/290/97", "295/110/139/290/105", "295/110/139/290/106", "295/110/139/290/109", "295/110/139/290/117", "295/110/139/290/118", "295/110/139/290/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/123"), (some "295/110/139/290/130/0/262"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/139/290/125/0"), (some "295/110/139/290/130/0/264"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/264", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/125/0", "295/110/139/290/125/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/125/134"), (some "295/110/139/290/130/0/264"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/264", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/125/0", "295/110/139/290/125/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/127"), (some "295/110/139/290/130/0/266"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/266", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/128"), (some "295/110/139/290/130/0/268"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/268", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/130"), (some "295/110/139/290/130/0/269"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/269", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/139/290/131"), (some "295/110/139/290/130/0/270"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/139/290/130/0/270", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/139/290/131"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/142/290/0"), (some "295/110/142/290/108/108"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"295/110/142/290/108/108", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/142"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/142/290/108"), (some "295/110/142/290/108/108"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"295/110/142/290/108/108", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["295/110/142"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "295/110/143/290/0"), (some "295/110/143/290/154/134"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/143/290/154/134", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/143/290/108"), (some "295/110/143/290/154/134"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/143/290/154/134", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "295/110/143/290/134"), (some "295/110/143/290/154/134"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/143/290/154/134", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "295/110/143/290/154"), (some "295/110/143/290/154/134"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/143/290/154/134", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "295/110/144/290/0"), (some "295/110/144/290/154/154/253"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"295/110/144/290/154/154/253", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/144/290/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "295/110/144/290/108"), (some "295/110/144/290/154/154/258"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/144/290/108"), (some "295/110/144/290/154/174"), (some ⟨2022, 2, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/144/290/134"), (some "295/110/144/290/154/154/260"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/144/290/134"), (some "295/110/144/290/154/174"), (some ⟨2022, 2, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/144/290/154"), (some "295/110/144/290/154/154/262"), (some ⟨2021, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"295/110/144/290/154/154/262", ⟨2021, 12, 15, by decide +kernel⟩, ⟨["295/110/144/290/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "295/110/145/290/19"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/0"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/108"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/145/289/154/283/134"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/154"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/174"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/187"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/207"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/225"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/237"), (some "296/112/194/287/108"), (some ⟨2023, 6, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/19"), (some "296/112/86/287/154"), (some ⟨2023, 2, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/78"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/88"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/0"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/108"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/145/289/187/283/134"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/154"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/174"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/187"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/207"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/225"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/237"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/187/283/1"), (some "296/112/86/287/134"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/225"), (some "296/111/29/287/134"), (some ⟨2022, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/117"), (some "296/111/29/287/154"), (some ⟨2022, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/108"), (some "296/111/18/287/108"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/290/19"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/145/290/35"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/0/283/0"), (some "296/111/18/287/108"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/0/283/108"), (some "296/111/18/287/108"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/0/283/134"), (some "296/111/18/287/108"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/0/283/154"), (some "296/111/18/287/108"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/0"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/108"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/134"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/154"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/174"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/187"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/207"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/145/289/154/283/225"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/154/283/237"), (some "296/111/18/287/134"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/0"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/108"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/134"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/154"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/174"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/187"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/207"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/225"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/237"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/145/289/174/283/1"), (some "296/111/18/287/154"), (some ⟨2022, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
