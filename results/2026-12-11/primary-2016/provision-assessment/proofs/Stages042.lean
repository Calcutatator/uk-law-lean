import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/455/150/449/219"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/234"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/238"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/247"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/250"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/257"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/262"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/263"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/268"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/272"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/275"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/278"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/91/455/150/449/280"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/284"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/289"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/294"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/295"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/296"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/300"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/150/449/302"), (some "446/159/0/425/150/444"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/159/0/425/150/444", ⟨2020, 1, 27, by decide +kernel⟩, ⟨["445/154/91/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 27, by decide +kernel⟩], 1),
  (⟨(some "445/154/91/455/256"), (some "446/160/223/425/150/434"), (some ⟨2021, 9, 20, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/91/455/256"), (some "446/159/0/425/150/447"), (some ⟨2020, 1, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/91/455/256"), (some "446/156/370/425/150/150"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/156/370/425/150/150", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["445/154/91/456/238", "445/154/91/455/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "445/154/91/455/256"), (some "446/155/149/425/150/150"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"446/155/149/425/150/150", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["445/154/91/456/238", "445/154/91/455/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/102/456/293"), (some "446/155/181/425/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/456/372"), (some "446/155/181/425/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/456/102/0/427"), (some "446/155/181/425/150/429"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/42"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/62"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/80"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/91"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/102"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/113"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/126"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/138"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/151"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/102/455/0/449/173"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/184"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/195"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/207"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/219"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/234"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/238"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/247"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/250"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/257"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/262"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/263"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/102/455/0/449/268"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/272"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/275"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/278"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/102/455/0/449/280"), (some "446/155/181/425/150/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/0"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/150"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/256"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/256"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/293"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/456/293"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/312"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/312"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/332"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/332"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/353"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/353"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/372"), none, (some ⟨2019, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/372"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/256"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/456/396/293/427"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/293/430"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/312"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/396/332"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/1/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/62"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/80"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/91"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/207"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/219"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/234"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/238"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/456/280"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/284"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/289"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/294"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 18),
  (⟨(some "445/154/126/456/296"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/302"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/303/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/303/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/303/256"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/303/293"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/456/305"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 29 := by decide +kernel
