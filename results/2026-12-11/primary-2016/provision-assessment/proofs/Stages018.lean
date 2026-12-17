import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/456/250"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/0"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/150"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/256"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/293"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/312"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/262"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/263"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/268"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/272"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/275"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/278"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/456/280"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/284"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/289"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/294"), (some "424/154/293/456/295/0/432"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/295"), (some "424/154/293/456/295/0/432"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/296"), (some "424/154/293/456/295/0/432"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/455/0"), (some "424/154/293/456/295/0/429"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/455/150"), (some "424/154/293/456/295/0/431"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/21"), (some "468/160/15/425/150/422"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/126"), (some "468/160/15/425/256"), (some ⟨2022, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/247"), (some "468/160/15/425/150/427"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/256"), (some "468/155/343/425/312/422"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/456/293"), (some "468/155/343/425/293/422"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/312"), (some "468/155/343/425/312/427"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/207"), (some "468/155/343/425/312/429"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/219"), (some "468/155/343/425/293/427"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/234"), (some "468/155/343/425/293/429"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/332"), (some "468/155/343/425/150"), (some ⟨2017, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/257/332"), (some "468/155/343/425/312/430"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/272"), (some "468/155/343/425/256"), (some ⟨2017, 5, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/275"), (some "468/155/343/425/293/430"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/278"), (some "468/155/343/425/293/430"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/280"), (some "468/155/343/425/293/430"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/455/0"), (some "468/155/343/425/312/431"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/455/150"), (some "468/155/343/425/312/432"), (some ⟨2017, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/0"), (some "424/154/312/456/150/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/312/456/150"), (some "424/154/312/456/150/0"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/256"), (some "424/154/312/456/150/0"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/0/0"), (some "468/154/380/425/150/422"), (some ⟨2016, 8, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/0/0"), (some "468/154/380/425/150/427"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/0/0"), (some "468/154/380/425/150/429"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/312/456/0/150"), (some "468/160/338/425/150"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/160/338/425/150", ⟨2021, 1, 21, by decide +kernel⟩, ⟨["424/154/312/456/0/150", "424/154/312/456/0/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/312/456/0/256"), (some "468/160/338/425/150"), (some ⟨2021, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/160/338/425/150", ⟨2021, 1, 21, by decide +kernel⟩, ⟨["424/154/312/456/0/150", "424/154/312/456/0/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/0"), (some "424/154/332/456/143/0/422"), (some ⟨2016, 4, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/332/456/143/0/422", ⟨2016, 4, 26, by decide +kernel⟩, ⟨["424/154/332/450/0", "424/154/332/456/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 4, 26, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/150"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/150"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/256"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/256"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/293"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/293"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/312"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/312"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/332"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/332"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/353"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/353"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/372"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/372"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/396"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/396"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/1"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/1"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/21"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/21"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/42"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/42"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/62"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/62"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/80"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/80"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/91"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/91"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/102"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/102"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/113"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/113"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/126"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/126"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/138"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/138"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/151"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/151"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/332/456/173"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/173/0"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/173/150"), (some "468/156/268/425/256"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/184"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/184"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/195"), (some "468/155/411/425/150"), (some ⟨2017, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/195"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/207"), (some "468/156/268/425/256"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/332/456/207"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/219"), (some "468/156/268/425/150/422"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/156/268/425/150/422", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["424/154/332/456/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "424/154/332/456/219"), (some "424/154/332/456/143/150"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/332/456/234"), (some "468/156/268/425/150/427"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/156/268/425/150/427", ⟨2018, 1, 25, by decide +kernel⟩, ⟨["424/154/332/456/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 25, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
