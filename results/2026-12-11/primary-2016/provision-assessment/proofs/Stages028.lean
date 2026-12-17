import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/80/456/372"), none, (some ⟨2017, 2, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/372"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/396/0"), none, (some ⟨2017, 2, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/396/0"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/396/150"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/396/256"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/396/293"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/1"), none, (some ⟨2017, 2, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/1"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/21"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/42"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/62"), none, (some ⟨2017, 2, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/80/456/80"), none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "426/154/80/456/91/256"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/91/293"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/91/312"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/91/332"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/91/353"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/91/372"), none, (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/102"), none, (some ⟨2017, 2, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/113"), (some "457/163/0/453/150"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/126"), (some "457/163/0/453/150"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/80/456/138"), (some "457/163/0/453/150"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/91/456/0"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/150"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/256"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/293"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/312"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/332"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/353"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/372"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/396"), (some "457/154/286/453/150/150"), (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/286/453/150/150", ⟨2017, 6, 30, by decide +kernel⟩, ⟨["426/154/91/456/256", "426/154/91/456/293", "426/154/91/456/312", "426/154/91/456/332", "426/154/91/456/353", "426/154/91/456/372", "426/154/91/456/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/91/456/1"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/21"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/42"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/91/456/62"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/80"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/91"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/102"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/113"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/126"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/138"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/151"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/173"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/184"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/195"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/456/207"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/91/456/219"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/455/449/0"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/455/449/150"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/91/455/449/256"), (some "457/154/286/453/150/0"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/332"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/353"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/372"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/396"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/1"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/21"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/42"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/62"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/456/80"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/91"), (some "457/155/153/453/150/422"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/422", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/102"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/113"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/126"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/138"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/151"), (some "457/155/153/453/150/427"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/427", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/151"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/173"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/184"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/195"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/207"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/219"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/456/234"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/238"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/247"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/250"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/257"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/262"), (some "457/155/153/453/150/429"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/429", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/262"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/263"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/268"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/272"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/275"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/278"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/280"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/456/284"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/289"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/294"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/295"), (some "457/155/153/453/150/430"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/430", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/295"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/296"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/300"), (some "457/155/153/453/150/431"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/431", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/302"), (some "457/155/153/453/150/432"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/432", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/302"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/303"), (some "457/155/153/453/150/433"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/433", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/303"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/305"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/311/0"), (some "457/155/153/453/150/434"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/434", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/311/0", "426/154/102/456/311/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/311/256"), (some "457/155/153/453/150/434"), (some ⟨2017, 9, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/155/153/453/150/434", ⟨2017, 9, 6, by decide +kernel⟩, ⟨["426/154/102/456/311/0", "426/154/102/456/311/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 6, by decide +kernel⟩], 1),
  (⟨(some "426/154/102/456/311/150"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
