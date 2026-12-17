import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/131"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/135"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/139"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/142"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/143"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/144"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/145"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/147"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/148"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/150"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/152"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/155"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/158"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/160"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/161"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/162"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/165"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/167"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/168"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/170"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/171"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/175"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/176"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/0"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/290/22/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/108/253"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/108/258"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/22/108/258"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/24"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/28"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/28"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/50/253"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/50/258"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/50/262"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/50/264"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/50/260"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/0/283/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/108"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/134"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/154"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/174"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/187"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/0/283/207"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/108/283/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/108/283/108"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/108/283/134"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/108/283/154"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/108/283/174"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/134/283/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/108"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/134"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/154"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/174"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/187"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/207"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/225"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/237"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/1"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/19"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/35"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/134/283/66"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/78"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/88"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/97"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/105"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/109"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/117"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/118"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/108"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/53"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/66"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/78"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/207/283/88"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/97"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/105"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/106"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/109"), none, (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/108"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/207/0"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/207/283/207/134"), none, (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/252"), (some "280/111/101/255/108/253"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/101/255/108/253", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/290/252"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/187/283/19"), (some "280/111/101/255/108/258"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"280/111/101/255/108/258", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/289/187/283/19"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "295/110/0/289/187/283/66"), (some "280/111/101/255/108/260"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/101/255/108/260", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/289/187/283/66", "295/110/0/289/187/283/119", "295/110/0/289/187/283/123", "295/110/0/289/187/283/125"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/187/283/119"), (some "280/111/101/255/108/260"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/101/255/108/260", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/289/187/283/66", "295/110/0/289/187/283/119", "295/110/0/289/187/283/123", "295/110/0/289/187/283/125"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "295/110/0/289/187/283/123"), (some "280/111/101/255/108/260"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/101/255/108/260", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/289/187/283/66", "295/110/0/289/187/283/119", "295/110/0/289/187/283/123", "295/110/0/289/187/283/125"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/187/283/125"), (some "280/111/101/255/108/260"), (some ⟨2022, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"280/111/101/255/108/260", ⟨2022, 4, 29, by decide +kernel⟩, ⟨["295/110/0/289/187/283/66", "295/110/0/289/187/283/119", "295/110/0/289/187/283/123", "295/110/0/289/187/283/125"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/290/170"), (some "296/110/65/287/108/260"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/43/108"), (some "296/110/40/287/108"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/43/187"), (some "296/110/40/287/108"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/290/52/258"), (some "280/110/136/255/108/253"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/134/283/53"), (some "296/110/65/287/108/253"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"296/110/65/287/108/253", ⟨2021, 12, 13, by decide +kernel⟩, ⟨["295/110/0/289/134/283/53", "295/110/0/289/134/283/119", "295/110/0/289/134/283/123", "295/110/0/289/134/283/125"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/134/283/119"), (some "296/110/65/287/108/253"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"296/110/65/287/108/253", ⟨2021, 12, 13, by decide +kernel⟩, ⟨["295/110/0/289/134/283/53", "295/110/0/289/134/283/119", "295/110/0/289/134/283/123", "295/110/0/289/134/283/125"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/134/283/123"), (some "296/110/65/287/108/253"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"296/110/65/287/108/253", ⟨2021, 12, 13, by decide +kernel⟩, ⟨["295/110/0/289/134/283/53", "295/110/0/289/134/283/119", "295/110/0/289/134/283/123", "295/110/0/289/134/283/125"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/134/283/125"), (some "296/110/65/287/108/253"), (some ⟨2021, 12, 13, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"296/110/65/287/108/253", ⟨2021, 12, 13, by decide +kernel⟩, ⟨["295/110/0/289/134/283/53", "295/110/0/289/134/283/119", "295/110/0/289/134/283/123", "295/110/0/289/134/283/125"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "295/110/0/289/19/283/53/0"), (some "280/110/136/255/108/258"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "295/110/0/289/19/283/53/108"), (some "280/110/136/255/108/258"), (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
