import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/42/449/138"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/151"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/173"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/184"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/195"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/207"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/219"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/234"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/247"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/250"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/257"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/262"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/42/449/263"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/268"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/272"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/275"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/278"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/280"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/284"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/289"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/294"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/295"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/296"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/42/449/300"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/42/449/302"), (some "462/154/361/453/256/430"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/0"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/150"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/256"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/293"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/312"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/332"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/353"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/372"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/396"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/1"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/21"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/80/449/42"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/62"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/80"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/91"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/102"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/113"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/126"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/138"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/151"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/173"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/184"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/195"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/80/449/207"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/219"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/234"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/238"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/80/449/247"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/0"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/150"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/256"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/293"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/312"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/332"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/353"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/91/449/0"), (some "462/155/363/453/256/435"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/150"), (some "462/155/363/453/256/435"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/256"), (some "462/155/363/453/256/435"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/293"), (some "462/155/363/453/256/440"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/312"), (some "462/155/363/453/256/440"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/332"), (some "462/155/363/453/256/440"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/353"), (some "462/155/363/453/256/440"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/0"), none, (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/150/0"), (some "462/154/412/453/150/427/435"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/150/150"), (some "462/154/412/453/150/427/435"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/256/0"), (some "462/154/412/453/150/427/436"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/91/449/256/150"), (some "462/154/412/453/150/427/436"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/91/449/372"), (some "462/154/412/453/150/427/437"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/0"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/150"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/256"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/293"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/312"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/332"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/353"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/372"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/396"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/1"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/21"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/102/449/42"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/62"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/80"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/91"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/102"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/102/449/113"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/113/449/0"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/150"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/256"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/293"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/455/113/449/312"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/113/449/332"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
