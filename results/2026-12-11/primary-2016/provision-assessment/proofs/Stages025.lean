import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/312/456/0"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/0"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/150"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/256"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/293"), (some "457/154/226/453/150/0"), (some ⟨2016, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/312"), (some "457/154/226/453/150/0"), (some ⟨2016, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/150/332"), (some "457/154/226/453/150/0"), (some ⟨2016, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/256"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/312/456/293"), (some "457/154/226/453/150/150"), (some ⟨2017, 6, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/0"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/150"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/256"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/353/456/293"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/312"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/332"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/353"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/372"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/396"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/1"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/21"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/42"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/62"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/80"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/91"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/353/456/102"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/113"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/195"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/207"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/219"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/234"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/238"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/247"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/250/0"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/250/150"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/456/250/150"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/353/455/449/256"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/455/449/293"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/455/449/0/312/422"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/455/449/0/312/427"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/353/455/449/150"), (some "457/154/174/453/150/0/427"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/0"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/0"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/0"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/150"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/0"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/150"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/256"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/456/150/256"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/293/422"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/293/422"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/150/293/427"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/0"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/150"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/0"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/150"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/0"), none, (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/150"), none, (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/256"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/293"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/456/256/312"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/332"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/256/353"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/293"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/312"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/332"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/353"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/353"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/372"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/396"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/1"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/21"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/456/42"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/62"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/80"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/91"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/102"), none, (some ⟨2016, 7, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/113"), none, (some ⟨2016, 7, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/126"), none, (some ⟨2017, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/138"), (some "457/155/276/453/150/422"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/138"), none, (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/138"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/151"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/173/0"), (some "457/162/362/453/150"), (some ⟨2023, 3, 29, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/372/456/173/150"), (some "457/162/362/453/150"), (some ⟨2023, 3, 29, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/173/0"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/173/150"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/173/256"), (some "457/162/362/453/150"), (some ⟨2023, 3, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "457/156/278/453/150"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"457/156/278/453/150", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["426/154/372/456/184/0", "426/154/372/456/184/150", "426/154/372/456/184/293", "426/154/372/456/184/312", "426/154/372/456/184/332"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "426/154/372/456/207"), none, (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/207"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/234"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/238"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/247/0"), none, (some ⟨2017, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/372/456/247/256"), (some "457/155/276/453/150/427"), (some ⟨2018, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/276/453/150/427", ⟨2018, 1, 10, by decide +kernel⟩, ⟨["426/154/372/456/247/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "426/154/372/456/250"), none, (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
