import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/294/370/143"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/294/370/222"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/294/370/249"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/294/370/265"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/0"), (some "383/149/320/347/249/143/345"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/143"), (some "383/149/320/347/249/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/222"), (some "383/149/320/347/249/143/350"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/279"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/294"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/310"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/329"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/1"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/310/370/15"), (some "383/149/320/347/249/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/28"), (some "383/149/320/347/249/143/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/40"), (some "383/149/320/347/249/143/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/223"), (some "383/149/320/347/249/143/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/52"), (some "383/149/320/347/249/143/354"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/69"), (some "383/149/320/347/249/143/355"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/82"), (some "383/149/320/347/249/143/356"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/98"), (some "383/149/320/347/249/143/356"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/176"), (some "383/149/320/347/249/143/361"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/190"), (some "383/149/320/347/249/143/361"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/194"), (some "383/149/320/347/249/143/361"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/200"), (some "383/149/320/347/249/143/361"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/310/370/207"), (some "383/149/320/347/249/143/362"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/211"), (some "383/149/320/347/249/143/363"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/214"), (some "383/149/320/347/249/143/364"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/218"), (some "383/149/320/347/249/143/365"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/229"), (some "383/149/320/347/249/143/368"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/112"), (some "383/149/320/347/249/222"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/129"), (some "383/149/320/347/249/222"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/144"), (some "383/149/320/347/249/222"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/249"), (some "383/149/257/347/265/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/265"), (some "383/149/257/347/265/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/310/370/164"), (some "383/148/215/347/265/349"), (some ⟨2014, 2, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/1/370/143"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/222"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/249"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/265"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/279"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/294"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/310"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/329"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/1"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/15"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/28"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/375/1/370/40"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/375/1/370/52"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/265"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/265"), (some "383/149/257/347/222/143/349"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/279"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/279"), (some "383/149/257/347/222/143/350"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/294"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/294"), (some "383/149/257/347/222/143/351"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/310"), (some "383/149/257/347/143/351"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/257/347/143/352"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "382/148/200/376/1"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/1"), (some "383/149/257/347/222/143/352"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/1"), (some "383/148/72/347/143/345"), (some ⟨2013, 6, 25, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/376/15/143"), (some "383/148/215/347/249/345"), (some ⟨2013, 12, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/15/222"), (some "383/148/215/347/249/345"), (some ⟨2013, 12, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/15/249"), (some "383/148/215/347/249/345"), (some ⟨2013, 12, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .targetUnresolved, [], 1),
  (⟨none, (some "383/148/215/347/249/349"), (some ⟨2013, 12, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "382/148/200/376/40"), (some "383/149/320/347/279"), (some ⟨2014, 4, 2, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/52/0"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/52/249"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/52/265"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/52/143"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/52/222"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/52/279"), (some "383/149/257/347/249/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/249/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/28/143", "382/148/200/376/28/222", "382/148/200/376/28/249", "382/148/200/376/28/265", "382/148/200/376/28/310", "382/148/200/376/28/329"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/376/52/143"), (some "383/148/215/347/222/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/52/222"), (some "383/148/215/347/222/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/52/279"), (some "383/148/215/347/222/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/82"), (some "383/148/215/347/222/349"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/0"), (some "383/148/215/347/222/350"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/143"), (some "383/148/215/347/143/0/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/222"), (some "383/148/215/347/143/0/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/249"), (some "383/148/215/347/143/0/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/98/265"), (some "383/148/215/347/143/0/345"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/112"), none, (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/112"), (some "383/149/257/347/222/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/129"), (some "383/149/257/347/143/353"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/200/376/144"), (some "383/149/257/347/143/354"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/164"), (some "383/148/215/347/143/0/349"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/176"), (some "383/149/257/347/143/355"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/190"), (some "383/148/215/347/143/0/350"), (some ⟨2013, 11, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/194"), (some "383/149/257/347/143/356"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/200"), (some "383/149/257/347/143/361"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/207"), (some "383/149/257/347/143/362"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/211"), (some "383/149/320/347/249/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/211"), (some "383/149/257/347/265/345"), (some ⟨2014, 2, 28, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/257/347/265/345", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["382/148/200/376/211"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/200/376/211"), (some "383/148/215/347/265/345"), (some ⟨2014, 2, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/214"), (some "383/149/320/347/265"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/200/376/239"), (some "383/149/132/347/143"), (some ⟨2014, 7, 31, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
