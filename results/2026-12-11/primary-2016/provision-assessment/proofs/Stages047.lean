import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/184/455/150/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/353"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/372"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/396"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/1"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/21"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/42"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/184/455/150/449/62"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/150/449/80"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/353"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/372"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/396"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/256/449/1"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/184/455/293/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/293/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/293/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/293/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/293/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/293/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/312/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/184/455/312/449/353"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/332/449/353"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/0"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/150"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/256"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/293"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/184/455/353/449/312"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/332"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/353"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/353/449/372"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/184/455/372"), (some "446/157/289/425/150"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/219/456/0"), (some "446/160/17/425/150"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/219/456/150"), (some "446/160/17/425/150"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/219/456/256"), (some "446/160/17/425/150"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/219/456/293"), (some "446/160/17/425/150"), (some ⟨2021, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/456/91"), (some "446/161/1/425/150/422"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/161/1/425/150/422", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["445/154/234/456/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/234/456/102"), (some "446/161/1/425/150/427"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/161/1/425/150/427", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["445/154/234/456/102"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/234/456/256/0"), (some "446/160/267/425/150/422"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/234/456/312"), (some "446/160/267/425/150/427"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/456/138"), (some "446/160/267/425/150/430"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/0"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/150"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/256"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/293"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/312"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/332"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/353"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/372"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/396"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/1"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/234/455/0/449/21"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/0/449/42"), (some "446/160/267/425/150/429"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/455/150/450/150"), (some "446/160/267/425/150/430"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/234/456/0"), (some "446/155/399/425/150/422"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/399/425/150/422", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/234/456/150"), (some "446/155/399/425/150/427"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/399/425/150/427", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/234/456/256/150"), (some "446/155/399/425/150/429"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/399/425/150/429", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/256/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/234/456/293"), (some "446/155/399/425/150/430"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/155/399/425/150/430", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/293"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/234/456/312"), (some "446/155/399/425/150/431"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/155/399/425/150/431", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/312"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/234/456/353"), (some "446/155/399/425/150/432"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/155/399/425/150/432", ⟨2017, 6, 1, by decide +kernel⟩, ⟨["445/154/234/456/353"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "460/154/0/456/0"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "460/154/0/456/150"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "460/154/0/456/256"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "460/154/0/456/353"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "460/154/0/456/372"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "460/154/0/456/1"), (some "462/154/46/425/150"), (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "460/154/0/456/312"), (some "462/154/405/425/150"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"462/154/405/425/150", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["460/154/0/456/312", "460/154/0/456/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "460/154/0/456/332"), (some "462/154/405/425/150"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"462/154/405/425/150", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["460/154/0/456/312", "460/154/0/456/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "460/154/0/456/293"), (some "462/154/320/425/150"), (some ⟨2016, 5, 16, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"462/154/320/425/150", ⟨2016, 5, 16, by decide +kernel⟩, ⟨["460/154/0/456/293", "460/154/0/456/396", "460/154/0/456/21"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "460/154/0/456/396"), (some "462/154/320/425/150"), (some ⟨2016, 5, 16, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"462/154/320/425/150", ⟨2016, 5, 16, by decide +kernel⟩, ⟨["460/154/0/456/293", "460/154/0/456/396", "460/154/0/456/21"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "460/154/0/456/21"), (some "462/154/320/425/150"), (some ⟨2016, 5, 16, by decide +kernel⟩), (some [.england]), .whole⟩, [⟨"462/154/320/425/150", ⟨2016, 5, 16, by decide +kernel⟩, ⟨["460/154/0/456/293", "460/154/0/456/396", "460/154/0/456/21"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "461/154/150/456/0"), (some "462/154/321/453/150"), (some ⟨2016, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/150/456/150"), (some "462/154/321/453/150"), (some ⟨2016, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/150/456/256"), (some "462/154/321/453/150"), (some ⟨2016, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/150/456/293"), (some "462/154/321/453/150"), (some ⟨2016, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
