import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/455/150/449/207"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/219"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/234"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/238"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/247"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/250"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/257"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/262"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/263"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/268"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/272"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/275"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/455/150/449/278"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/280"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/284"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/289"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/294"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/295"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/0"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/150"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/256"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/293"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/312"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/332"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/150/456/353"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/396"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/1"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/21"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/91"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/102/0"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/102/150"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/102/256"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/113"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/138"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/151"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/173"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/150/456/184"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/195"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/207"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/219"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/234"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/150/456/247"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/250"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/257"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/262"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/263"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/268"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/150/456/272"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/275"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/280"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/284"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/289/0"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/289/150"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/0"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/150"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/256"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/293"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/312"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/332"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/150/455/150/449/353"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/372"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/396"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/1"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/21"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/42"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/62"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/80"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/455/150/449/91"), (some "457/155/97/453/150"), (some ⟨2017, 6, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/150/456/62"), (some "457/154/281/453/150/422"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/281/453/150/422", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["426/154/150/456/62"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/150/456/80"), (some "457/154/281/453/150/427"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/281/453/150/427", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["426/154/150/456/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/150/456/102/293"), (some "457/154/146/453/150/429"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/429", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/102/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/150/456/126"), (some "457/154/146/453/150/430"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/430", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "426/154/150/456/238/293"), (some "457/154/146/453/150/431"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/431", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/238/293"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "426/154/150/456/278/0"), (some "457/154/146/453/150/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/432", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/278"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/150/456/278/150"), (some "457/154/146/453/150/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/432", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/278"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/150/456/278/256"), (some "457/154/146/453/150/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/432", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/278"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/150/456/278/293"), (some "457/154/146/453/150/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/432", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/278"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/150/456/278/312"), (some "457/154/146/453/150/432"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/432", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/278"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "426/154/150/456/289/150"), (some "457/154/146/453/150/433"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/146/453/150/433", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/289/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/150/455/150/449/102"), (some "457/154/146/453/150/434"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/434", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/455/150/449/102"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "426/154/150/456/372"), (some "457/154/146/453/150/422"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/146/453/150/422", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/372"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/150/456/42"), (some "457/154/146/453/150/427"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/146/453/150/427", ⟨2016, 9, 1, by decide +kernel⟩, ⟨["426/154/150/456/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "426/154/256/456/0"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/256/456/150"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/456/256"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/0"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/150"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/256"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/293"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/312"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/332"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/353"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/372"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/396"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/256/455/449/1"), (some "457/154/229/453/150"), (some ⟨2016, 12, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
