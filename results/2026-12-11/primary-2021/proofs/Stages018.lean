import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/117"), (some "279/110/187/290/162/0/253/273"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/118"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/118"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/118"), (some "279/110/187/290/162/0/253/273"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/119"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/119"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/119"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/123"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/123"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/123"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/125"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/125"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/125"), (some "279/110/187/290/162/0/253/273"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/127"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/127"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/127"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/128"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/128"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/128"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/130"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/130"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/130"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/131"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/131"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/131"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/135"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/135"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/135"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/139"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/139"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/139"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/142"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/142"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/142"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/143"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/143"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/143"), (some "279/110/187/290/162/0/253/273"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/144"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/144"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/144"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/145"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/145"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/145"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/147"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/147"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/147"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/148"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/148"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/148"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/150"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/150"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/150"), (some "279/110/187/290/162/0/253/297/260"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/150/0"), (some "280/110/121/255/108/253"), (some ⟨2021, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/152"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/152"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/152"), (some "279/110/187/290/162/0/253/298"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/155"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/155"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/290/155"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/290/158"), (some "279/110/187/290/162/0/262"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/187/290/162/0/262", ⟨2021, 8, 10, by decide +kernel⟩, ⟨["279/110/187/290/158"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 10, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/290/160"), (some "279/110/187/290/162/0/264"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/187/290/162/0/264", ⟨2021, 8, 10, by decide +kernel⟩, ⟨["279/110/187/284/134", "279/110/187/290/160", "279/110/187/290/161", "279/110/187/290/162", "279/110/187/290/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "279/110/187/290/161"), (some "279/110/187/290/162/0/264"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/187/290/162/0/264", ⟨2021, 8, 10, by decide +kernel⟩, ⟨["279/110/187/284/134", "279/110/187/290/160", "279/110/187/290/161", "279/110/187/290/162", "279/110/187/290/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "279/110/187/290/162"), (some "279/110/187/290/162/0/264"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/187/290/162/0/264", ⟨2021, 8, 10, by decide +kernel⟩, ⟨["279/110/187/284/134", "279/110/187/290/160", "279/110/187/290/161", "279/110/187/290/162", "279/110/187/290/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "279/110/187/290/165"), (some "279/110/187/290/162/0/264"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"279/110/187/290/162/0/264", ⟨2021, 8, 10, by decide +kernel⟩, ⟨["279/110/187/284/134", "279/110/187/290/160", "279/110/187/290/161", "279/110/187/290/162", "279/110/187/290/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 8, 10, by decide +kernel⟩], 1),
  (⟨(some "279/110/187/289/0/283/0"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/108"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/134"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/154"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/174"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/0"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/108"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/134"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/0/283/154"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/174"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/0/283/0"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/0/283/108"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/0/283/134"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/0/283/154"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/0/283/174"), (some "279/110/187/290/162/108"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "279/110/187/289/108/283/225"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/237"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/1"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/19"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/35"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "279/110/187/289/108/283/53"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/66"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/78"), (some "280/111/20/255/108/253"), (some ⟨2022, 3, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/225"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/237"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/1"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/19"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/35"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/53"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/66"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/78"), (some "280/111/20/255/108/258"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "279/110/187/289/108/283/0"), (some "279/110/187/290/162/0/258"), (some ⟨2021, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
