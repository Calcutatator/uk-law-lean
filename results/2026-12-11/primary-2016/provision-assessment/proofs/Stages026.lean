import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/456/257"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/0"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/150"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/256"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/293"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/312"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/332"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/353"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/372"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/396"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/1"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/21"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/455/449/42"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/62"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/80"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/102"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/113"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/126"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/138"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/151"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/173"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/184"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/195"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/207"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/455/449/219"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/91"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/455/449/151"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/396/456/0/256/422"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/0/256/422"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/150"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/256"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/293"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/312"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/353"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/372"), (some "457/156/219/453/150/422"), (some ⟨2018, 2, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/396/456/396"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/1"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/21"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/42"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/62"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/80"), (some "457/156/219/453/150/427"), (some ⟨2018, 2, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/91"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/102"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/113"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/126"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/138"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/151"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/396/456/173"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/0"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/150"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/256"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/150"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/256"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/293"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/312"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/332"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/184/353"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/195"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/207"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/396/456/219/150/422"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/219/150/422"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/234"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/238"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/247"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/250"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/257"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/262"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/263"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/268"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/272"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/396/456/275/0"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/275/150"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/275/256"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/275/293"), none, (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/275/293"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/278"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/280"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/284"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/289"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/294"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/302"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/456/302"), (some "457/155/407/453/150/422"), (some ⟨2017, 4, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/155/407/453/150/422", ⟨2017, 4, 24, by decide +kernel⟩, ⟨["426/154/396/456/302"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/396/455/449/0"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/150"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/256"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/293"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/312"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/332/150/422"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/396/455/449/332/150/427"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "457/155/407/453/150/427"), (some ⟨2017, 4, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/407/453/150/427", ⟨2017, 4, 24, by decide +kernel⟩, ⟨["426/154/396/455/449/332/0", "426/154/396/455/449/332/150/429"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "426/154/396/456/332"), (some "457/155/94/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/1/456/256"), (some "457/155/268/453/150/256"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/1/456/256"), none, (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/1/456/293"), (some "457/155/268/453/150/256"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
