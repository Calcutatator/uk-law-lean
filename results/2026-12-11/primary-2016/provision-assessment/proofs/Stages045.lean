import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/151/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/372"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/396"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/173/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/173/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/173/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/184/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/353"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/312"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/372"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/396"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "445/154/173/456/195/150"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/256"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/293"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/332"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/396"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/195/312/422"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/312/427"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/312/429"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/195/312/430"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/207"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/219"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/238"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/247/0"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/250"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/257"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/262"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/263"), (some "446/156/418/425/150/422"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/455/0/449/0"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/150"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/256"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/293"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/312"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/0"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/150"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "445/154/173/455/0/449/332/256/422/436"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/293"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/312"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/332"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/455/0/449/332/353"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/0"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/150"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/256"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/293"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/312"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/332"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/353"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/372"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/396"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/372"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/396"), (some "446/156/418/425/150/427"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/455/150/449/0"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/150"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/256"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/293"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/312"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/332"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/353"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/150/449/372"), (some "446/156/418/425/150/429"), (some ⟨2018, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/156/418/425/150/429", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["445/154/173/455/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/456/138/150"), (some "446/154/216/425/293/432"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/138/256"), (some "446/154/216/425/293/432"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/312"), (some "446/154/216/425/293/433"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/151/332"), (some "446/154/216/425/293/433"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/173/256"), (some "446/154/216/425/293/434"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/293"), (some "446/154/216/425/293/435"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/184/353"), (some "446/154/216/425/293/435"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "446/154/216/425/293/440"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "445/154/173/456/234"), (some "446/154/216/425/293/441"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/275/312"), (some "446/154/216/425/256/422"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/275/62"), (some "446/154/216/425/256/422"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/278/353"), (some "446/154/216/425/256/427"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/284/353"), (some "446/154/216/425/256/429"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/289/0/422"), (some "446/154/216/425/256/430"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/294/256"), (some "446/154/216/425/256/431"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/296/332"), (some "446/154/216/425/256/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "445/154/173/456/310"), (some "446/154/216/425/150"), (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"446/154/216/425/150", ⟨2016, 8, 1, by decide +kernel⟩, ⟨["445/154/173/456/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "445/154/173/455/0/449/293"), (some "446/154/216/425/293/442/435"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/332/256/422/436"), (some "446/154/216/425/293/442/436"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/312"), (some "446/154/216/425/293/442/437"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/353/332"), (some "446/154/216/425/293/442/437"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/455/0/449/1"), (some "446/154/216/425/293/442/438"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/150"), (some "446/154/216/425/293/422"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/332/42"), (some "446/154/216/425/293/427"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/80/353"), (some "446/154/216/425/293/429"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/91"), (some "446/154/216/425/293/430"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/293"), (some "446/154/216/425/293/431"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "445/154/173/456/126/332"), (some "446/154/216/425/293/431"), (some ⟨2016, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
