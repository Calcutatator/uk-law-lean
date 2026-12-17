import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/284"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/289"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/294"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/295"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/296"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/300"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/302"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/303"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/305"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/308"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/310"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/311"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/313"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/315"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/316"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/317"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/318"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/319"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/322"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/325"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/327"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/328"), (some "468/154/307/425/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/333"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/338"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/340"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/342"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/344"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/345"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/0"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/150"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/256"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/293"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/312"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/332"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/353"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/372"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/396"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/1"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/21"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/42"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/62"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/80"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/91"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/102"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/113"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/126"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/138"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/151"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/173"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/184"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/195"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/207"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/219"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/234"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/238"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/247"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/250"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/257"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/262"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/263"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/268"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/272"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/275"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/278"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/280"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/284"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/289"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/294"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/295"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/296"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/300"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/302"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/303"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/305"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/308"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/310"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/311"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/313"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/315"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/316"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/317"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/318"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/319"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/322"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/325"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/327"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/328"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/333"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/338"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/340"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/342"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/344"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/345"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/456/0"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/150"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/256"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 21, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
