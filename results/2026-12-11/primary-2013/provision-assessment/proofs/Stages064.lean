import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/11"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/12"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/13"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/14"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/16"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/30/0"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/30/222"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/39"), (some "383/149/196/347/143/349"), (some ⟨2014, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/39"), (some "383/149/196/347/222/349/359"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/41"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/44"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/45/0"), (some "383/149/230/347/143/143"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/45/143/345"), (some "383/149/230/347/143/0/350"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/230/347/143/0/350", ⟨2014, 12, 31, by decide +kernel⟩, ⟨["382/148/236/376/45/143/345"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/46"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/47"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/48"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/49"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/51"), (some "383/149/305/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/305/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/51", "382/148/236/376/53/0", "382/148/236/376/53/143", "382/148/236/376/53/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/0"), (some "383/149/305/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/305/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/51", "382/148/236/376/53/0", "382/148/236/376/53/143", "382/148/236/376/53/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/143"), (some "383/149/305/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/305/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/51", "382/148/236/376/53/0", "382/148/236/376/53/143", "382/148/236/376/53/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/222"), (some "383/149/305/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/305/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/51", "382/148/236/376/53/0", "382/148/236/376/53/143", "382/148/236/376/53/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/249"), (some "383/149/307/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/307/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/53/249", "382/148/236/376/53/265", "382/148/236/376/53/279"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/265"), (some "383/149/307/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/307/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/53/249", "382/148/236/376/53/265", "382/148/236/376/53/279"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/236/376/53/279"), (some "383/149/307/347/143"), (some ⟨2014, 3, 21, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/307/347/143", ⟨2014, 3, 21, by decide +kernel⟩, ⟨["382/148/236/376/53/249", "382/148/236/376/53/265", "382/148/236/376/53/279"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/54"), (some "383/149/244/347/143/0/350"), (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/54"), (some "383/149/244/347/143/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/0"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/143"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/222"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/249"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/265"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/279"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/294"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/310"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/329"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/1"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/0/370/15"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/28"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/0/370/40"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/0"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/143"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/222"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/249"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/265"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "382/148/236/375/143/370/279/310"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/294"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/310"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/143/370/329"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/1"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/15"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/28"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/40"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/52"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/69"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/82"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/98"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/112"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/129"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/144"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/143/370/164"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/176"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/190"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/194"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/200"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/207"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/211"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/214"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/218"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/223"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/229"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/233"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/143/370/236"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/249"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/143/370/279/310"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/0"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/143"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/222"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/249"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/265"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/279"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/1"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/15"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/28"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/222/370/40"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/52"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/69"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "382/148/236/375/222/370/112"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/143"), (some "383/149/119/347/143/249/345"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/294"), (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/310"), (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/329"), (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/82/349/356"), (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/222/370/98/349/356"), (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/119/347/143/249/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel
