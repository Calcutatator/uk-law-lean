import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/1/370/222"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/249"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/265"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/279"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/294"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/310"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/329"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/1"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/15"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/28"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/40"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/52"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/1/370/69"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/82"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/98"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/112"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/129"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/144"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/164"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/176"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/190"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/194"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/200"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/207"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/1/370/211"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/214"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/218"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/223"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/229"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/233"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/1/370/236"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/15/370/0"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/15/370/143"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/15/370/222"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/15/370/249"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/15/370/265"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/15/370/279"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/0"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/143"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/222"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/249"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/265"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/279"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/294"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/310"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/329"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/1"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/15"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/28/370/28"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/40"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/52"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/69"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/28/370/82"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/0"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/143"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/222"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/249"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/265"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/279"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/294"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/40/370/310"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/329"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/40/370/1"), (some "383/149/253/347/143/0/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/0"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/143"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/222"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/249"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/265"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/279"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/294"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/310"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/329"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/52/370/1"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/15"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/28"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/40"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/52"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/69"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/82"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/98"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/112"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/129"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/190"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/194"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/194/375/52/370/200"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/207"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/211"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/214"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/52/370/218"), (some "383/149/253/347/143/0/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/0"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/143"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/222"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/249"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/265"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/279"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/194/375/69/370/294"), (some "383/149/253/347/143/0/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
