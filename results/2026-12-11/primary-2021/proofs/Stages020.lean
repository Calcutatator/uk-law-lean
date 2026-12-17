import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/19"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, none, (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "279/110/207/290/19/237"), none, (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/19/1"), none, (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/19/237"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/19/1"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/35"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/35"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/53"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/53"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/66"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/66"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/78"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/78"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/88"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/88"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/97"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/97"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/105"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/106"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/109"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/117"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/117"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/118"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/118"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/119"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/119"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/123"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/123"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/125"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/127"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/127"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/128"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/128"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/130"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/130"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/131"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/135"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/135"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/139"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/139"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/142"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/142"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/143"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/143"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/144"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/144"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/145"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/145"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/147"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/147"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/148"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/148"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/150"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/150"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/152"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/155"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/155"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/158"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/160"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/160"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/161"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/161"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/162"), (some "279/110/207/290/168/0/253"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/253", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/162"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/290/165/0"), none, (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/165/0"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/165/0"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/165/0"), (some "279/110/207/290/168/0/262"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/165/108"), (some "279/110/207/290/168/0/258"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/258", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/165/108", "279/110/207/290/165/134", "279/110/207/290/165/154", "279/110/207/290/165/174", "279/110/207/290/165/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/290/165/134"), (some "279/110/207/290/168/0/258"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/258", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/165/108", "279/110/207/290/165/134", "279/110/207/290/165/154", "279/110/207/290/165/174", "279/110/207/290/165/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/290/165/154"), (some "279/110/207/290/168/0/258"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/258", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/165/108", "279/110/207/290/165/134", "279/110/207/290/165/154", "279/110/207/290/165/174", "279/110/207/290/165/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/290/165/174"), (some "279/110/207/290/168/0/258"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/258", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/165/108", "279/110/207/290/165/134", "279/110/207/290/165/154", "279/110/207/290/165/174", "279/110/207/290/165/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/290/165/187"), (some "279/110/207/290/168/0/258"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/258", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/165/108", "279/110/207/290/165/134", "279/110/207/290/165/154", "279/110/207/290/165/174", "279/110/207/290/165/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/290/167"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/167"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/290/167"), (some "279/110/207/290/168/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/207/290/168"), (some "279/110/207/290/168/0/260"), (some ⟨2021, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/207/290/168/0/260", ⟨2021, 8, 27, by decide +kernel⟩, ⟨["279/110/207/290/168"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 27, by decide +kernel⟩], 1),
  (⟨(some "279/110/207/289/0/283/108/108/258"), none, (some ⟨2022, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/108/108/253"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/108/108/258"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/134"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/154"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/187"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/207/289/0/283/207/108/258"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/1"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/35/258"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/35/260"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/53"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/78/108"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/97"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/105"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/109"), none, (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "279/110/207/289/0/283/174"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/207/289/0/283/207/108/253"), none, (some ⟨2021, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
