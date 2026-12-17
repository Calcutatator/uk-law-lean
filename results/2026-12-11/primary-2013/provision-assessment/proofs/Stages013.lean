import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/0/370/265"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/279"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/294"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/310"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/329"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/1"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/15"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/28"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/40"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/0/370/52"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/329"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/28"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/190"), (some "389/149/15/347/143/349"), (some ⟨2014, 1, 7, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/0"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/143"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/249"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/310"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/329"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/28"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/52"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/69"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/82"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/98"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/164"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/176"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/194"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/207"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/214"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/223"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/229"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/233"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/236"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/241"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/243"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/251"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/256"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/258"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/259"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/260"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/261"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/267"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/269"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/270"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/272"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/273"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/276"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/277"), (some "389/149/15/347/222/0/351"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/279/375/143/370/0"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/143"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/222"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/249"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/265"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/279"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/294"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/310"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/329"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/1"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/15"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/28"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/40"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/52"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/69"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/82"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/98"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/112"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/129"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/144"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/164"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/176"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/190"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/194"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/200"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/207"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/211"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/214"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/218"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/223"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/229"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/233"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/236"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/239"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/241"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/242"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/243"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/279/375/143/370/245"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/247"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/250"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/251"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/254"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/256"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/258"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/259"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/260"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/261"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/262"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/279/375/143/370/263"), (some "346/148/279/376/285/143"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
