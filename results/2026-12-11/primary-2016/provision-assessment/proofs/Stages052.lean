import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/150/449/151/256"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/173/256"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/184"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/195"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/207"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/219"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/234"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/238"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/247"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/250"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/257"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/262"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/150/449/268"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/272"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/275"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/278"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/280"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/284"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/289"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/294"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/295"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/296"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/300"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/302"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/150/449/303"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/305"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/308"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/310"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/311"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/315"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/316"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/317"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/318"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/319"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/322"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/325"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/150/449/327"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/328"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/333"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/338"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/340"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/342"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/344"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/345"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/347"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/348"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/349"), (some "462/155/300/453/150/433"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/313/332"), (some "462/155/300/453/256/0"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "462/154/341/453/150/150/422"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/80/455/150/449/312"), (some "462/154/341/453/150/150/427"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/332"), (some "462/154/341/453/150/150/427"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/353"), (some "462/154/341/453/150/150/427"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/154/341/453/150/150/429"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/80/455/150/449/396/0"), (some "462/154/341/453/150/150/430"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/396/150"), (some "462/154/341/453/150/150/430"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/396/293"), (some "462/154/341/453/150/150/430"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/21"), (some "462/154/341/453/150/150/431"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/91"), (some "462/154/341/453/150/150/432"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/102"), (some "462/154/341/453/150/150/432"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/113"), (some "462/154/341/453/150/150/432"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/150/449/126"), (some "462/154/341/453/150/150/432"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/154/341/453/150/150/433"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "462/154/341/453/150/150/434"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/80/455/150/449/263"), (some "462/154/341/453/150/150/435"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/150/449/349"), (some "462/154/341/453/150/150/440"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/0"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/150"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/256"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/293"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/312"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/353"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/372"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/256/449/396"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/1"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/21"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/42"), (some "462/155/300/453/150/434"), (some ⟨2017, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/0"), (some "462/154/341/453/150/256/422"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/256/449/332"), (some "462/154/341/453/150/256/427"), (some ⟨2016, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/150"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/256"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/353"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/396"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/42"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/91"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/102"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/113"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
