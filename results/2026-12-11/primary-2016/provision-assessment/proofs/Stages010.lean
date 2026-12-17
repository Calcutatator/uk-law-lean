import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/293"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/312"), (some "468/155/66/425/150/256/429"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/312"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/332"), (some "468/160/128/425/150/427"), (some ⟨2021, 2, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/160/128/425/150/427", ⟨2021, 2, 23, by decide +kernel⟩, ⟨["424/154/150/456/332"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/332"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/332"), none, (some ⟨2018, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/332"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/353"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/353"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/372"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/372"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/396"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/396"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/1"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/1"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/21"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/21"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/42"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/42"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/62"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/62"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/80"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/80"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/91"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/91"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/102"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/102"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/113"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/113"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/126"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/126"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/138"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/138"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/151"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/151"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/173"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/173"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/184"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/184"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/195"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/195"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/207"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/207"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/219"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/219"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/234"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/234"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/238"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/238"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/247"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/247"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/250"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/250"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/257"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/257"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/262"), (some "468/155/66/425/150/256/430"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/262"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/263"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/263"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/268"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/268"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/272"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/272"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/275"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/275"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/278"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/278"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/280"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/280"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/284"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/284"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/289"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/289"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/294"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/294"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/295"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/295"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/296"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/296"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/300"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/300"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/302"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/302"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/303"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/303"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/305"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/305"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/308"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/308"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/310"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/310"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/311"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/311"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/313"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/313"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/315"), (some "468/155/66/425/150/256/431"), (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
