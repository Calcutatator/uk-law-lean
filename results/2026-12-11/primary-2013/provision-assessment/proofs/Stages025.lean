import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/376/82"), (some "383/149/252/347/222/349"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/252/347/222/349", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/279/376/82"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/98"), (some "383/148/296/347/222/350"), (some ⟨2013, 4, 2, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/222/350", ⟨2013, 4, 2, by decide +kernel⟩, ⟨["382/148/279/376/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/112"), (some "383/149/252/347/222/350"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/252/347/222/350", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/279/376/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/129"), (some "383/149/237/347/143"), (some ⟨2014, 5, 22, by decide +kernel⟩), none, .whole⟩, [⟨"383/149/237/347/143", ⟨2014, 5, 22, by decide +kernel⟩, ⟨["382/148/279/376/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/144"), (some "383/149/252/347/222/351"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/252/347/222/351", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/279/376/144"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/164"), (some "383/149/252/347/222/352"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/252/347/222/352", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["382/148/279/376/164"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/176"), (some "383/148/296/347/222/351"), (some ⟨2013, 4, 2, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/222/351", ⟨2013, 4, 2, by decide +kernel⟩, ⟨["382/148/279/376/176"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/376/190"), (some "383/148/296/347/222/352"), (some ⟨2013, 4, 2, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/296/347/222/352", ⟨2013, 4, 2, by decide +kernel⟩, ⟨["382/148/279/376/190"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/0/370/0"), (some "383/149/195/347/143/361"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/361", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/0"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/0/370/143"), (some "383/149/195/347/143/361"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/361", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/0"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/0/370/222"), (some "383/149/195/347/143/361"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/361", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/0"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/0/370/0"), (some "383/149/252/347/265/362"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/0/370/0"), (some "383/149/252/347/265/362"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/0/370/143"), (some "383/149/252/347/265/362"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/0/370/143"), (some "383/149/252/347/265/362"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/0/370/222"), (some "383/149/252/347/265/362"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/0/370/222"), (some "383/149/252/347/265/362"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/143/370/0"), (some "383/148/175/347/143/350"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/350", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/143/370/143"), (some "383/148/175/347/143/350"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/350", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/143/370/222"), (some "383/148/175/347/143/350"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/350", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/143/370/249"), (some "383/148/175/347/143/350"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/350", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/143/370/265"), (some "383/148/175/347/143/350"), (some ⟨2013, 2, 5, by decide +kernel⟩), none, .whole⟩, [⟨"383/148/175/347/143/350", ⟨2013, 2, 5, by decide +kernel⟩, ⟨["382/148/279/375/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/222"), (some "383/149/195/347/143/362"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/362", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/222"], []⟩, (some [.northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/222"), (some "383/149/252/347/265/363"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/222"), (some "383/149/252/347/265/363"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/0"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/143"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/222"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/249"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/265"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/279"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/294"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/310"), (some "383/149/195/347/143/363"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/0"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/0"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/249"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/249"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/265"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/265"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/279"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/279"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/294"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/294"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/249/370/310"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/249/370/310"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/0"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/143"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/222"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/265"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/279"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/294"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/310"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/329/143"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/329/222"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/329/249"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/1"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/15"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/28"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/40"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/52"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/69"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/82"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/98"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/112"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/129"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/144"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/164"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/176"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/190"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/194"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/200"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/207"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/211"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/214"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/218"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/223"), (some "383/149/195/347/143/364"), (some ⟨2014, 9, 15, by decide +kernel⟩), none, .qualified⟩, [⟨"383/149/195/347/143/364", ⟨2014, 9, 15, by decide +kernel⟩, ⟨["382/148/279/375/265"], []⟩, (some [.northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/279/375/265/370/0"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/0"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/279/375/265/370/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/222"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/265"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/265"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/279"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/279"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/294"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/294"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/310"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/310"), (some "383/149/252/347/265/364"), (some ⟨2014, 9, 19, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/279/375/265/370/329/143"), (some "383/149/252/347/265/364"), (some ⟨2014, 6, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
