import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/376/262/279/345"), (some "383/150/339/347/143/345"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/263"), (some "383/152/249/347/143"), (some ⟨2017, 2, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/263"), (some "383/150/339/347/143/350"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/263/349"), (some "383/149/228/347/222"), (some ⟨2014, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/266"), (some "383/148/192/347/143"), (some ⟨2013, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/266"), (some "383/148/192/347/143"), (some ⟨2013, 10, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/266"), (some "383/148/95/347/143/0/345"), (some ⟨2013, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/95/347/143/0/345", ⟨2013, 7, 29, by decide +kernel⟩, ⟨["382/148/176/376/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/376/266"), (some "383/148/95/347/143/143/345"), (some ⟨2013, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/267"), (some "383/148/9/347/143/356"), (some ⟨2013, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/9/347/143/356", ⟨2013, 5, 8, by decide +kernel⟩, ⟨["382/148/176/376/267"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/176/376/269"), (some "383/148/9/347/249/345"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/270"), (some "383/148/9/347/249/349"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/271"), (some "383/148/9/347/249/350"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/376/272/0"), (some "383/148/9/347/249/351"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/143"), (some "383/148/9/347/249/351"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/222"), (some "383/149/228/347/143/345"), (some ⟨2014, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/222"), (some "383/148/9/347/249/352"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/249"), (some "383/149/228/347/143/349"), (some ⟨2014, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/265"), (some "383/148/9/347/249/353"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/279"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/294"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/310"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/329"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/1"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/15"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/376/272/28"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/40"), (some "383/148/9/347/249/354"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/52"), (some "383/149/228/347/143/350"), (some ⟨2014, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/272/52"), (some "383/148/9/347/249/355"), (some ⟨2013, 6, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/376/273"), (some "383/153/85/347/143"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/153/85/347/143", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["382/148/176/376/273", "382/148/176/375/176"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/376/273"), (some "383/153/84/347/143"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/153/84/347/143", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["382/148/176/376/273", "382/148/176/375/176"], []⟩, (some [.scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/376/273"), (some "383/149/234/347/143"), (some ⟨2015, 3, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/234/347/143", ⟨2015, 3, 2, by decide +kernel⟩, ⟨["382/148/176/376/273", "382/148/176/375/176"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/376/276"), (some "383/148/221/347/222"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/221/347/222", ⟨2014, 2, 1, by decide +kernel⟩, ⟨["382/148/176/376/276"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/176/375/0/370/0"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/143"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/222"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/249"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/0/370/265"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/279"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/310"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/329"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/1"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/15"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/28"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/40"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/52"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/69"), (some "383/148/95/347/222/349"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/0/370/294"), (some "383/148/9/347/222/356"), (some ⟨2013, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/9/347/222/356", ⟨2013, 5, 27, by decide +kernel⟩, ⟨["382/148/176/375/0/370/294"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/143/370/143"), (some "383/148/95/347/222/352"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/143/370/222"), (some "383/148/95/347/222/352"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/143/370/279"), (some "383/148/95/347/222/352"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/143/370/294"), (some "383/148/95/347/222/352"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/143/370/310"), (some "383/148/95/347/222/352"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/143/370/0"), (some "383/148/9/347/222/361"), (some ⟨2013, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/9/347/222/361", ⟨2013, 5, 27, by decide +kernel⟩, ⟨["382/148/176/375/143/370/0", "382/148/176/375/143/370/249", "382/148/176/375/143/370/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 27, by decide +kernel⟩], 1),
  (⟨(some "382/148/176/375/143/370/249"), (some "383/148/9/347/222/361"), (some ⟨2013, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/9/347/222/361", ⟨2013, 5, 27, by decide +kernel⟩, ⟨["382/148/176/375/143/370/0", "382/148/176/375/143/370/249", "382/148/176/375/143/370/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 27, by decide +kernel⟩], 1),
  (⟨(some "382/148/176/375/143/370/265"), (some "383/148/9/347/222/361"), (some ⟨2013, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/9/347/222/361", ⟨2013, 5, 27, by decide +kernel⟩, ⟨["382/148/176/375/143/370/0", "382/148/176/375/143/370/249", "382/148/176/375/143/370/265"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/176/375/222/370/0"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/143"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/222"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/249"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/265"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/222/370/279"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/294"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/310"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/329"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/1"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/15"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/28"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/40"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/52"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/69"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/82"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/98"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/222/370/112"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/129"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/144"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/164"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/176"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/190"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/194"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/200"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/207"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/211"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/214"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/218"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/176/375/222/370/223"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/229"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/233"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/236"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/241"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/242"), (some "383/148/95/347/222/354"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/222/370/239"), (some "383/148/9/347/143/361"), (some ⟨2013, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/9/347/143/361", ⟨2013, 5, 8, by decide +kernel⟩, ⟨["382/148/176/375/222/370/239"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "382/148/176/375/249/370/143"), (some "383/148/95/347/222/362"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/249/370/222"), (some "383/148/95/347/222/362"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/249/370/249"), (some "383/148/95/347/222/362"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/249/370/265"), (some "383/148/95/347/222/362"), (some ⟨2013, 10, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/176/375/249/370/0"), (some "383/148/9/347/143/362"), (some ⟨2013, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/9/347/143/362", ⟨2013, 5, 8, by decide +kernel⟩, ⟨["382/148/176/375/249/370/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 8, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
