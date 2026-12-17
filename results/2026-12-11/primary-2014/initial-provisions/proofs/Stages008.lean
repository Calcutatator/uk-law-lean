import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/284"), (some "443/155/5/386/149/149/383"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/284"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/305"), (some "443/155/5/386/149/149/388"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/305"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/305"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/318"), (some "443/155/5/386/149/149/390"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/318"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/318"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/331"), (some "443/155/5/386/149/149/392"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/331"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/331"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/347"), (some "443/155/5/386/149/149/394"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/347"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/347"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/363"), (some "443/155/5/386/149/149/396"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/363"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/1"), (some "443/155/5/386/149/149/398"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/1"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/1"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/17"), (some "443/155/5/386/149/149/400"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/17"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/30"), (some "443/155/5/386/149/149/402"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/30"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/30"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/49"), (some "443/155/5/386/149/149/407"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/49"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/61"), (some "443/154/126/386/149/392"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/61"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/61"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/75"), (some "443/154/126/386/149/394"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/75"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/75"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/87"), (some "443/154/126/386/149/396"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/87"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/87"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/102"), (some "443/154/126/386/149/398"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/102"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/119"), (some "443/154/126/386/149/400"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/119"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/134"), (some "443/154/126/386/149/402"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/134"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/134"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/150"), (some "443/154/126/386/149/407"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/150"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "385/153/331/430/150"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/176"), (some "443/154/126/386/149/409"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/176"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/176"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/189"), (some "443/154/126/386/149/411"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/189"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/201"), (some "443/154/126/386/149/413"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/201"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/201"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/214"), (some "443/154/126/386/149/415"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/214"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/229"), (some "443/154/126/386/149/419"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/229"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/237"), (some "443/154/126/386/149/421"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/237"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/242"), (some "443/154/126/386/149/425"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/242"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/247"), (some "443/155/5/386/149/149/409"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/247"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/251"), (some "443/155/5/386/149/149/411"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/251"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/251"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/255"), (some "443/155/5/386/149/149/413"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/255"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/258"), (some "443/155/5/386/149/149/415"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/258"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/262"), (some "443/155/5/386/149/149/419"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/262"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/263"), (some "443/155/5/386/149/149/421"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/263"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/268"), (some "443/155/5/386/149/149/425"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/268"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/268"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/269"), (some "443/155/5/386/149/149/426"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/269"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/272"), (some "443/154/126/386/149/426"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/272"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/276"), (some "443/154/126/386/149/428"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/276"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/280"), (some "443/154/126/386/149/432"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/280"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/282"), (some "443/154/126/386/149/433"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/282"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/285"), (some "443/155/5/386/149/149/428"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/285"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/285"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/288"), (some "443/155/5/386/149/149/432"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/288"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/288"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/291"), (some "443/155/5/386/149/149/433"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/291"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/291"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
