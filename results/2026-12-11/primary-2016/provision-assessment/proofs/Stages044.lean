import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/455/150/449/91"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/102"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/113"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/126"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/138"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/151"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/173"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/150/449/184"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/256"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/293"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/312"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/455/256/449/332"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/353"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/372"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/256/449/396"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/256/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/256/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/256/396"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/256/256"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/293"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/284"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/126/455/372/449/289"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/308"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/310/0"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/310/150"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/310/312"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/310/332"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/372/449/355"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/126/455/21"), none, (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/0"), (some "446/156/30/425/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/150"), (some "446/156/30/425/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/256"), (some "446/156/30/425/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/293"), (some "446/156/30/425/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/138/455"), (some "446/156/30/425/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/0"), (some "446/155/368/425/150"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/150"), (some "446/155/368/425/150"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/256"), (some "446/155/368/425/150"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/456/293"), (some "446/155/368/425/150"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/138/455"), (some "446/155/368/425/150"), (some ⟨2017, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "445/154/173/456/332/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/332/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/372"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/396"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/1"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/21"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/42"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/372"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/396"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/1"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/21"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/42"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/62"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/102"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/113/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/113/372"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/126/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
