import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/28"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/40"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/52"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/69"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/82"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/98"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/112"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/129"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/144"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/164"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/176"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/190"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/194"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨none, (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "382/148/279/375/249/370/15"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/15"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/28"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/28"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/40"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/40"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/52"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/52"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/69"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/69"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/82"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/82"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/98"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/98"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/112"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/112"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/129"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/129"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/144"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/144"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/164"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/164"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/176"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/176"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/190"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/190"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/194"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/194"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/0"), (some "383/149/195/347/143/345"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/345", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/0"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/0"), (some "383/149/252/347/265/345"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/0"), (some "383/149/252/347/265/345"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/0"), (some "383/149/195/347/143/349"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/349", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/143/0", "382/148/279/376/143/143", "382/148/279/376/143/222", "382/148/279/376/143/249", "382/148/279/376/143/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/143/143"), (some "383/149/195/347/143/349"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/349", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/143/0", "382/148/279/376/143/143", "382/148/279/376/143/222", "382/148/279/376/143/249", "382/148/279/376/143/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/376/143/222"), (some "383/149/195/347/143/349"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/349", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/143/0", "382/148/279/376/143/143", "382/148/279/376/143/222", "382/148/279/376/143/249", "382/148/279/376/143/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/143/249"), (some "383/149/195/347/143/349"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/349", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/143/0", "382/148/279/376/143/143", "382/148/279/376/143/222", "382/148/279/376/143/249", "382/148/279/376/143/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/143/265"), (some "383/149/195/347/143/349"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/349", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/143/0", "382/148/279/376/143/143", "382/148/279/376/143/222", "382/148/279/376/143/249", "382/148/279/376/143/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/143/0"), (some "383/149/252/347/265/349"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/143"), (some "383/149/252/347/265/349"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/222"), (some "383/149/252/347/265/349"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/249"), (some "383/149/252/347/265/349"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/265"), (some "383/149/252/347/265/349"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/0"), (some "383/149/252/347/265/349"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/143"), (some "383/149/252/347/265/349"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/222"), (some "383/149/252/347/265/349"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/249"), (some "383/149/252/347/265/349"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/376/143/265"), (some "383/149/252/347/265/349"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/143/279"), (some "383/148/175/347/143/345"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/345", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/376/143/279"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/222"), (some "383/149/252/347/265/350"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/222"), (some "383/149/252/347/265/350"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/249"), (some "383/149/195/347/143/350"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/350", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/249"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/249"), (some "383/149/252/347/265/351"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/249"), (some "383/149/252/347/265/351"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/265"), (some "383/149/195/347/143/351"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/351", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/265"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/265"), (some "383/149/252/347/265/352"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/265"), (some "383/149/252/347/265/352"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/279"), (some "383/148/340/347/143"), (some ⟨2013, 4, 23, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/340/347/143", ⟨2013, 4, 23, by decide +kernel⟩, ⟨["382/148/279/376/279"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/294"), (some "383/149/195/347/143/352"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/352", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/294"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/376/294"), (some "383/149/252/347/265/353"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/294"), (some "383/149/252/347/265/353"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/310"), (some "383/149/195/347/143/353"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/353", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/310"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/310"), (some "383/149/252/347/265/354"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/310"), (some "383/149/252/347/265/354"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/329"), (some "383/149/195/347/143/354"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/354", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/329"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/329"), (some "383/149/252/347/265/355"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/329"), (some "383/149/252/347/265/355"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/1"), (some "383/148/296/347/222/345"), (some ⟨2013, 4, 2, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/222/345", ⟨2013, 4, 2, by decide +kernel⟩, ⟨["382/148/279/376/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/15"), (some "383/148/296/347/143"), (some ⟨2013, 3, 25, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/143", ⟨2013, 3, 25, by decide +kernel⟩, ⟨["382/148/279/376/15"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/28"), (some "383/149/195/347/143/355"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/355", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/28"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/28"), (some "383/149/252/347/265/356"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/376/28"), (some "383/149/252/347/265/356"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/40/0"), (some "383/149/195/347/143/356"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/356", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/40/0", "382/148/279/376/40/143"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/40/143"), (some "383/149/195/347/143/356"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/356", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/376/40/0", "382/148/279/376/40/143"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/40/0"), (some "383/149/252/347/265/361"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/40/0"), (some "383/149/252/347/265/361"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/40/143"), (some "383/149/252/347/265/361"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/40/143"), (some "383/149/252/347/265/361"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/376/40/143"), (some "383/148/175/347/143/349"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .qualified⟩, [⟨"383/148/175/347/143/349", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/376/40/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/40/222"), (some "383/149/252/347/143"), (some ⟨2014, 2, 26, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/252/347/143", ⟨2014, 2, 26, by decide +kernel⟩, ⟨["382/148/279/376/40/222", "382/148/279/376/40/249"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/40/249"), (some "383/149/252/347/143"), (some ⟨2014, 2, 26, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/252/347/143", ⟨2014, 2, 26, by decide +kernel⟩, ⟨["382/148/279/376/40/222", "382/148/279/376/40/249"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/52"), (some "383/149/252/347/222/345"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/252/347/222/345", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/279/376/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/69"), (some "383/148/296/347/222/349"), (some ⟨2013, 4, 2, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/222/349", ⟨2013, 4, 2, by decide +kernel⟩, ⟨["382/148/279/376/69"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
