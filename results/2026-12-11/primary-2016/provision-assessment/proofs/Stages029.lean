import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/456/311/293"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/313"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/0"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/150"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/256"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/293"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/312"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/332"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/353"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/372"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/396"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/1"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/455/449/21"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/42"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/62"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/80"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/91"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/102"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/113"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/126"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/138"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/151"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/173"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/455/449/184"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/102/455/449/195"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/0"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/150"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/256"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/293"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/102/456/312"), (some "457/156/360/453/150"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/0"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/150"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/256"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/293"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/312"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/332"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/113/456/353"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/396"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/1"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/21"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/42"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/62"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/80"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/91"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/102"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/113"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/126"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/138"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/113/456/151"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/173"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/184"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/195"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/207"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/219"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/234"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/238"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/247"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/250"), (some "457/154/264/453/150/150"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/113/456/372"), (some "457/154/264/453/150/0"), (some ⟨2016, 11, 9, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/264/453/150/0", ⟨2016, 11, 9, by decide +kernel⟩, ⟨["426/154/113/456/372"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/126/456/23/0"), (some "457/159/299/453/150"), (some ⟨2021, 2, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/23/256"), (some "457/159/299/453/150"), (some ⟨2021, 2, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/23/150"), (some "457/159/299/453/150"), (some ⟨2021, 2, 28, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/23/293"), (some "457/159/299/453/150"), (some ⟨2021, 2, 28, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/22"), (some "457/159/299/453/150"), (some ⟨2021, 2, 28, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/289"), (some "457/159/287/453/150"), (some ⟨2020, 12, 16, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/59"), (some "457/159/287/453/150"), (some ⟨2020, 12, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/303"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/305"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/308"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/310"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/311"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/313"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/315"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/150"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/256"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/293"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/312"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/332"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/353"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/372"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/316/396"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/318"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/319"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/322"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/325"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/327"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/328"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/333"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/338"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/340"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/342"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/344"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/345"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/347"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/348"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/349"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
