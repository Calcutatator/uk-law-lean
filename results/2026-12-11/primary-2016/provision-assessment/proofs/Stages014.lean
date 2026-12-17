import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/137"), (some "424/154/150/456/136/150"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/150/456/136/150", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/150/456/136", "424/154/150/456/133", "424/154/150/456/135", "424/154/150/456/137", "424/154/150/456/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/456/139"), (some "424/154/150/456/136/150"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/150/456/136/150", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/150/456/136", "424/154/150/456/133", "424/154/150/456/135", "424/154/150/456/137", "424/154/150/456/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/455/0/449/293"), (some "468/157/388/425/150/256/422"), (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/312"), (some "468/157/388/425/150/256/422"), (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/332"), (some "468/157/388/425/150/256/422"), (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/353"), (some "468/157/388/425/150/256/422"), (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/396"), (some "468/157/388/425/150/256/422"), (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/0"), (some "468/155/66/425/150/256/427"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/150"), (some "468/155/66/425/150/256/427"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/256"), (some "468/155/66/425/150/256/427"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/372"), (some "468/155/66/425/150/256/427"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/0/449/0"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/0/449/150"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/256"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/293"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/312"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/332"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/353"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/372"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/0/449/396"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/0"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/150"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/256"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/293"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/150/449/312"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/332"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/353"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/372"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/396"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/1"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/21"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/42"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/62"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/80"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/91"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/102"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/150/449/113"), (some "468/155/261/425/150/427"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/150/449/0"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/150"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/256"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/293"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/312"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/332"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/353"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/372"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/396"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/1"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/21"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/150/449/42"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/62"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/80"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/91"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/102"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/150/449/113"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/257"), (some "468/160/128/425/150/429"), (some ⟨2021, 2, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/160/128/425/150/429", ⟨2021, 2, 23, by decide +kernel⟩, ⟨["424/154/150/455/256/449/257"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 23, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/455/256/449/293/429"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/293/431"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/293/432"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/312"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/42"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/62"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/80"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/91"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/113"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/126"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/138"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/151"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/173"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/184"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/195"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/207"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/247/427"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/247/429"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/0"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/150"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/256"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "424/154/150/455/256/449/332"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/353"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/372"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/396"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/1"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/21"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/102"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/455/256/449/219"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/234"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/238"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/247/422"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/250"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/262"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/263"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/268"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/272"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/275"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/278"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/455/256/449/280"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
