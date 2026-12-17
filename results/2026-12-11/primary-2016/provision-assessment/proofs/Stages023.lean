import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/300"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/302"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/303"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/305"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/308"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/310"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/311"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/313"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/315"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/316"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/317"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/318"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/319"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/322"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/325"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/327"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/328"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/333"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/338"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/340"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/342"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/344"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/345"), (some "457/155/418/425/150/422"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/347"), (some "457/155/418/425/150/427"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/348"), (some "457/155/418/425/150/429"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/349"), (some "457/155/418/425/150/430"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/350"), (some "457/155/418/425/150/431"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/359"), (some "457/155/418/425/150/432"), (some ⟨2017, 5, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/368"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/370"), none, (some ⟨2017, 5, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/373"), none, (some ⟨2017, 5, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/0"), none, (some ⟨2017, 5, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/150"), none, (some ⟨2017, 5, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/312"), none, (some ⟨2017, 5, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/256"), (some "457/155/418/425/293/0"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/293"), (some "457/155/418/425/293/0"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/376/332"), (some "457/155/418/425/312"), (some ⟨2017, 8, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/376/353"), (some "457/155/418/425/312"), (some ⟨2017, 8, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/379"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/381"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/382"), (some "457/154/410/425/150"), (some ⟨2016, 3, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"457/154/410/425/150", ⟨2016, 3, 10, by decide +kernel⟩, ⟨["426/154/0/456/382"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "426/154/0/456/390"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/393"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/394"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/397"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/399"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/401"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/404"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/407"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/410"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/413"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/415"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/417"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/418"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/2"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/4"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/6"), (some "457/157/279/425/256/427"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/157/279/425/256/427", ⟨2020, 1, 10, by decide +kernel⟩, ⟨["426/154/0/456/6"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/7"), (some "457/157/279/425/256/429"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/157/279/425/256/429", ⟨2020, 1, 10, by decide +kernel⟩, ⟨["426/154/0/456/7"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/456/10"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/11"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/456/16"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/19"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "426/154/0/456/22/150/422"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/23/0"), none, (some ⟨2017, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/456/24"), (some "457/154/149/425/150"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"457/154/149/425/150", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["426/154/0/456/24"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "426/154/0/455/0/449/0"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/0/449/150"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/0/449/256"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/0/449/293"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/0/449/312"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/0/449/332"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/455/0/449/353"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/0"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/150"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/256"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/293"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/312"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/332"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/353"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/372"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/396"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/1"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/21"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "426/154/0/455/150/449/42"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/62"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/80"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/91"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/102"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/113"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/126"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/138"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/151"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/173"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/184"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "426/154/0/455/150/449/195"), none, (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
