import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/293/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/293/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/293/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/293/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/332"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/353"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/372"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/312/449/396"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/1"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/21"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/42"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/62"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/80"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/91"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/102"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/113"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/126"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/138"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/151"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/312/449/173"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/184"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/195"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/207"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/219"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/234"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/238"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/247"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/250"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/257"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/262"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/263"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/312/449/268"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/272"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/275"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/278"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/280"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/284"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/289"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/312/449/294"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/332/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/332"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/353"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/372"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/396"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/1"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/21"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/42"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/62"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/80"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/91"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/102"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/332/449/113"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/126"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/138"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/151"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/173"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/184"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/195"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/207"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/219"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/234"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/238"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/247"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/332/449/250"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/257"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/262"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/332/449/263"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/353/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/353/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/0"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/150"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/256"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/293"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/312"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/332"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/173/455/372/449/353"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/372"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/396"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/1"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/21"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/42"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/62"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/80"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/91"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/102"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/113"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/173/455/372/449/126"), (some "457/154/252/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
