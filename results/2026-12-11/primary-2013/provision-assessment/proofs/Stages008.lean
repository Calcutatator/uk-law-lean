import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/285"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/287"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/288"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/289"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/292"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/293"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/295"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/297"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/298"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/299"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/300"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/301"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/302"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/303"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/306"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/308/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/311"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/312"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/316"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/318"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/321"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/323"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/324"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/325"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/326"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/327"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/330"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/331"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/332"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/0"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/143"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/222"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/249"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/265"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/279"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/294"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/310"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/329"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/1"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/15"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/28"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/40"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/52"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/69"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/82"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/98"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/112"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/129"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/144"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/164"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/176"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/190"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/194"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/200"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/207"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/211"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/214"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/218"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/223"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/229"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/233"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/236"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/239"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/241"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/242"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/243"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/245"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/247"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/250"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/251"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/254"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/256"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/258"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/259"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/260"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/261"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/262"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/263"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/266"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/267"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/269"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/270"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/271"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/272"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/273"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/276"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/277"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/278"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/280"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/281"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/283"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/284"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/285"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/287"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/288"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
