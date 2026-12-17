import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/28/376/329/143"), none, (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/1"), none, (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/15/0"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/15/143"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/15/143"), none, (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/28"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/129"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/164"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/164"), none, (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/249"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/249"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/279"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/28/375/370/294"), none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨none, none, (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "348/148/28/375/370/329"), none, (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/143/349"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/294/351"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "348/148/28/376/143"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/222"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/249"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/265/143"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/279/0"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/28/376/294"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/310/0"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/310/143"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/310/222"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/329/0"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/40"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/52"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/69"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/82"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/98"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/129"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/164"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/28/375/370/0"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/265"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/294"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "348/148/28/375/370/310/279"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/310/112"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/310/176/350"), none, (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/0"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/265/0"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/279/143"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/40"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/112"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "348/148/28/376/144"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/164"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/376/164"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/0"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/143/349"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "348/148/28/375/370/310/190/345/358"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/310/190/345/359"), none, (some ⟨2014, 1, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/143/294/351"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "348/148/28/375/370/222"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "348/148/28/375/370/310/176/350"), none, (some ⟨2013, 10, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "366/148/222/376/249"), (some "367/150/204/347/143"), (some ⟨2015, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"367/150/204/347/143", ⟨2015, 6, 1, by decide +kernel⟩, ⟨["366/148/222/376/249"], []⟩, (some [.northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "366/148/294/376/40/0"), (some "367/148/133/347/143"), (some ⟨2013, 7, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/148/133/347/143", ⟨2013, 7, 13, by decide +kernel⟩, ⟨["366/148/294/376/40/0"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 13, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/40/0"), (some "367/148/85/347/143"), (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/148/85/347/143", ⟨2013, 6, 8, by decide +kernel⟩, ⟨["366/148/294/376/40/0"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2013, 6, 8, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/40/0"), (some "367/150/219/347/143"), (some ⟨2015, 7, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/150/219/347/143", ⟨2015, 7, 10, by decide +kernel⟩, ⟨["366/148/294/376/40/0"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2015, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/0"), (some "367/149/270/347/143/345"), (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/149/270/347/143/345", ⟨2014, 3, 1, by decide +kernel⟩, ⟨["366/148/294/376/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/143"), (some "367/149/111/347/143/345"), (some ⟨2014, 6, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/149/111/347/143/345", ⟨2014, 6, 24, by decide +kernel⟩, ⟨["366/148/294/376/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 6, 24, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/249"), (some "367/149/111/347/143/349"), (some ⟨2014, 6, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/149/111/347/143/349", ⟨2014, 6, 24, by decide +kernel⟩, ⟨["366/148/294/376/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 6, 24, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/376/265"), (some "367/149/111/347/143/350"), (some ⟨2014, 6, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/149/111/347/143/350", ⟨2014, 6, 24, by decide +kernel⟩, ⟨["366/148/294/376/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 6, 24, by decide +kernel⟩], 1),
  (⟨(some "366/148/294/375/0"), (some "367/149/270/347/143/349"), (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"367/149/270/347/143/349", ⟨2014, 3, 1, by decide +kernel⟩, ⟨["366/148/294/375/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "381/148/0/376/143"), (some "380/148/222/347/143"), (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/0"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/143"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "381/148/143/376/222"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/249"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/265"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/279"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/294"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/310"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/329/0"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/329/0"), (some "380/148/143/347/143"), (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/376/329/143"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/0"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/143"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/222"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "381/148/143/375/370/249"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/265"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/279"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/294"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/310"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/329"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/15"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/28"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/40"), (some "380/149/0/347/143"), (some ⟨2014, 2, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "381/148/143/375/370/1"), (some "380/148/143/347/143"), (some ⟨2013, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/0/376/0"), (some "383/148/291/347/249/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/291/347/249/345", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/0/376/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/0/376/143"), (some "383/148/291/347/249/349"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/291/347/249/349", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["382/148/0/376/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
