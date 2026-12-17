import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/112/304/147/298/256"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/1"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/15"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/26"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/38"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/52"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/69"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/84"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/92"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/99"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/105"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/113"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/112/304/147/298/129"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/130"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/112/304/147/298/131"), (some "295/114/167/275/112"), (some ⟨2015, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/112/147"), (some "295/114/149/275/112/112/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/147/0"), (some "295/115/221/275/112/273"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/172/112"), (some "295/114/149/275/112/112/277"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/240/147"), (some "295/114/149/275/112/112/278"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/240/223"), (some "295/114/149/275/112/112/278"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/240/240"), (some "295/114/149/275/112/112/278"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/1"), (some "295/115/221/275/112/277"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/38/112"), (some "295/114/149/275/112/112/284"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/52/112"), (some "295/114/149/275/112/112/289"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/305/69"), (some "295/114/149/275/112/112/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/84/0"), (some "295/114/149/275/112/112/279"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/84/212"), (some "295/114/149/275/112/112/279"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/92/172"), (some "295/114/149/275/112/112/280"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/92/197"), (some "295/114/149/275/112/112/280"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/99/0"), (some "295/114/149/275/112/112/281"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/99/112"), (some "295/115/221/275/112/278"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/99/147"), (some "295/115/221/275/112/278"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/99/172"), (some "295/115/221/275/112/278"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/105"), (some "295/114/149/275/112/112/282"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/113"), (some "295/115/221/275/112/279"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/130/0"), (some "295/114/149/275/112/112/283"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/305/131"), (some "295/115/221/275/112/280"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/131"), (some "295/114/156/275/112/112/273"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/131"), (some "295/114/149/275/112/0/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/0"), (some "295/114/156/275/112/0/273"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/112"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/147"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/172"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/197"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/212"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/223"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/240"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/134/256"), (some "295/114/149/275/112/0/273"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/305/138"), (some "295/114/156/275/112/147"), (some ⟨2015, 10, 12, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/138"), (some "295/114/149/275/112/112/291"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/140/0"), (some "295/114/156/275/112/172"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/140/112"), (some "295/114/156/275/112/172"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/140/147"), (some "295/114/156/275/112/112/277"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/145"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/145"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/0"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/112"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/147"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/172"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/0"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/305/148/112"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/147"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/172"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/197"), (some "295/116/185/275/112/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/148/197"), (some "295/116/166/275/112/273"), (some ⟨2017, 2, 9, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/150"), (some "295/116/185/275/112/0/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/150"), (some "295/116/185/275/112/0/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/152"), (some "295/114/149/275/112/0/292"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/161"), (some "295/114/149/275/112/147"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/163"), (some "295/114/149/275/112/0/277"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/166"), (some "295/114/149/275/112/0/278"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/168"), (some "295/114/149/275/112/0/279"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/305/171"), (some "295/114/149/275/112/0/280"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/176"), (some "295/114/149/275/112/0/281"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/180"), (some "295/114/149/275/112/0/282"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/183"), (some "295/117/176/275/112/0"), (some ⟨2018, 3, 9, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/185"), (some "295/114/149/275/112/0/283"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/187"), (some "295/114/149/275/112/0/284"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/192"), (some "295/114/149/275/112/0/289"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/193"), (some "295/116/185/275/197/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/305/193"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/240/298/172"), (some "295/114/149/275/112/112/284"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/1/298/172"), (some "295/114/149/275/112/112/289"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/15/298/240"), (some "295/114/149/275/112/112/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/15/298/1"), (some "295/114/149/275/112/112/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/112"), (some "295/115/221/275/112/280"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/212/0"), (some "295/115/221/275/112/280"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/212/147"), (some "295/115/221/275/112/281"), (some ⟨2016, 2, 25, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/240"), (some "295/114/156/275/112/112/273"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/228"), (some "295/114/156/275/112/112/273"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/129"), (some "295/114/156/275/112/112/278"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/231"), (some "295/114/156/275/112/112/278"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/243"), (some "295/114/149/275/112/0/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/26/298/245/277"), (some "295/114/149/275/112/0/290"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/38/298/0"), (some "295/114/156/275/112/0/273"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/38/298/134"), (some "295/114/156/275/112/0/277"), (some ⟨2015, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
