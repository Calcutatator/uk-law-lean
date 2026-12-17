import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/0/370/222"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/249"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/265"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/279"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/294"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/310"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/329"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/1"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/15"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/28"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/40"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/52"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/0/370/69"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/82"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/98"), (some "389/149/110/347/143/352"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/0/370/0"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/143"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/222"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/249"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/265"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/279"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/294"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/310"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/329"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/0/370/1"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/15"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/28"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/40"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/52"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/69"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/82"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/0/370/98"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/0"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/143"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/222"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/249"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/143/370/265"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/279"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/294"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/310"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/329"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/1"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/15"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/28"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/40"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/52"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/69"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/82"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/143/370/98"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/112"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/129"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/144"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/164"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/176"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/190"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/194"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/200"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/207"), (some "389/148/114/347/222/353"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/143/370/0"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/143"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/143/370/222"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/249"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/265"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/279"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/294"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/310"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/329"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/1"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/15"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/28"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/40"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/52"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/143/370/69"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/82"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/98"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/112"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/129"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/144"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/164"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/176"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/190"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/194"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/200"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/375/143/370/207"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/375/222/370/0"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/143"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/222"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/249"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/265"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/279"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/294"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/310"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/329"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/1"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/15"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/375/222/370/28"), (some "389/148/114/347/222/354"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
