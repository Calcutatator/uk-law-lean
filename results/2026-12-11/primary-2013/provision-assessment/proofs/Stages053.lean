import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/249/370/265"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/279"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/294"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/310"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/329"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/1"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/15"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/28"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/40"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/98"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/129"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/144"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/249/370/164"), (some "383/150/249/347/249/0/349"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/0"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/52"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/69"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/82"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/112"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/249/370/176"), (some "383/148/215/347/222/351"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/0"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/143"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/222"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/249"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/265"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/265/370/279"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/294"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/310"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/329"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/1"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/15"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/28"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/40"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/52"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/69"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/82"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/98"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/265/370/112"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/129"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/144"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/164"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/176"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/190"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/194"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/200"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/207"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/211"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/214"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/218"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/265/370/0"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/143"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/222"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/249"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/265"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/279"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/294"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/310"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/329"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/1"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/15"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/28"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/265/370/40"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/52"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/69"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/82"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/98"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/112"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/129"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/144"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/164"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/176"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/190"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/194"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/265/370/200"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/207"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/211"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/214"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/265/370/218"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/0"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/143"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/222"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/249"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/265"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/279"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/294"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/279/370/310"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/329"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/1"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/15"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/28"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/40"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/52"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/69"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/82"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/98"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/279/370/112"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/294/370/0"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
