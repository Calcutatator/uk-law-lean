import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/350"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/354"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/355"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/359"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/360"), none, (some ⟨2020, 4, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/294"), (some "457/157/297/453/150/422"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/296"), (some "457/157/297/453/150/427"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2018, 6, 27, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/126/456/316/1/427"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/317"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/60/0"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/0/449/0"), none, (some ⟨2018, 6, 27, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/316/1/427"), (some "457/156/418/453/150"), (some ⟨2018, 4, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/289"), none, (some ⟨2018, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/294"), none, (some ⟨2018, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/295"), none, (some ⟨2018, 5, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/296"), none, (some ⟨2018, 5, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/385/0"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/385/256"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/126/455/150/449/0"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/150"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/293"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/312"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/455/150/449/332"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/150"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/256"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/293"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/312"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/332"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/353"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/372"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/396"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/1"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/21"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/42"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/455/150/449/353/62"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/80"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/91"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/113"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/126"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/138"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/151"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/173"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/184"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/195"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/207"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/219"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/455/150/449/353/234"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/238"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/247"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/372"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/396"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/385/150"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/387"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/390"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/393"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/394"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/397"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/399"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/11"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/60/150"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/256"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/0"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/102/422"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/455/150/449/353/257/422"), none, (some ⟨2017, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/24"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/25"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/29"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/30"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/32"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/34"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/38"), none, (some ⟨2017, 6, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/381"), (some "457/154/282/453/150"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/282/453/150", ⟨2016, 12, 31, by decide +kernel⟩, ⟨["426/154/126/456/381", "426/154/126/456/382"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/126/456/382"), (some "457/154/282/453/150"), (some ⟨2016, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/282/453/150", ⟨2016, 12, 31, by decide +kernel⟩, ⟨["426/154/126/456/381", "426/154/126/456/382"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/126/456/385/0"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/385/256"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/394"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/401"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/417"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/2"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/4"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/6"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/7"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/126/456/10"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/17"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "426/154/126/456/19"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/22"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/23/150"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/23/293"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/39"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/43"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/44"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/47"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/126/456/49"), none, (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
