import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/151/456/370"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/373"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/376"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/379"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/381"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/382"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/385"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/390"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/393"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/151/456/394/0/427"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/397"), none, (some ⟨2023, 6, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/151/456/399"), none, (some ⟨2025, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/401"), none, (some ⟨2025, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/404"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/404"), none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/407"), none, (some ⟨2023, 6, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/410"), none, (some ⟨2023, 6, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/415"), (some "457/160/57/453/150"), (some ⟨2021, 3, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/160/57/453/150", ⟨2021, 3, 24, by decide +kernel⟩, ⟨["426/154/151/456/415"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "426/154/151/456/417"), (some "457/156/99/453/150"), (some ⟨2018, 6, 1, by decide +kernel⟩), none, .whole⟩, [⟨"457/156/99/453/150", ⟨2018, 6, 1, by decide +kernel⟩, ⟨["426/154/151/456/417"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/151/456/418"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/4"), none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/7"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/0"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/151/456/10/0"), none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/150"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/256"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/293"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/312"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/10/332"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/11"), none, (some ⟨2023, 6, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/19"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/22"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/22"), none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/456/23"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/455/0/449/0"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/151/455/0/449/150"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/455/150"), none, (some ⟨2019, 4, 4, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/151/455/150"), none, (some ⟨2016, 12, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/372"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/396"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/1"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/21"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/42"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/62"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/80"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/91"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/102"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/113"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/126"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/138"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/151"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/173"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/184"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/195"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/207"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/219"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/234"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/238"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/247"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/250"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/257"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/262"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/263"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/268"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/272"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/275"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/278"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/280"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/284"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/289"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/294"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/295"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/296"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/300"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/302"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/303"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/305"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/308"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/310"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/311"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/313"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/315"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/316"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/456/317"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/318"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/319"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/322"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/325"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/327"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/328"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/333"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/338"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/340"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/342"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/456/344"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
