import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/1/305/241/0"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/241/112"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/241/0"), none, (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/241/112"), none, (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/241/147"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/243"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/245"), none, (some ⟨2017, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/247"), none, (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/1/305/0"), none, (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/15"), (some "306/122/92/302/112"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/256"), (some "306/117/256/302/112/277"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/26"), (some "306/117/256/302/112/273"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/26/305/84"), none, (some ⟨2017, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/92"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/99"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "276/114/26/305/113"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/129"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/130"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/131"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/134"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/138"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/139"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/140"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/26/305/143"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/145"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/148"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/150"), none, (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/112"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/147"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/172"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/197"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/212"), none, (some ⟨2017, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/304/298/112"), (some "306/115/169/302/112"), (some ⟨2016, 12, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/169/302/112", ⟨2016, 12, 17, by decide +kernel⟩, ⟨["276/114/26/304/298/112", "276/114/26/304/298/172", "276/114/26/304/298/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/26/304/298/172"), (some "306/115/169/302/112"), (some ⟨2016, 12, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/169/302/112", ⟨2016, 12, 17, by decide +kernel⟩, ⟨["276/114/26/304/298/112", "276/114/26/304/298/172", "276/114/26/304/298/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "276/114/26/304/298/197"), (some "306/115/169/302/112"), (some ⟨2016, 12, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"306/115/169/302/112", ⟨2016, 12, 17, by decide +kernel⟩, ⟨["276/114/26/304/298/112", "276/114/26/304/298/172", "276/114/26/304/298/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/26/305/0"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/112"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/147"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/172"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/197"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/212"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/223"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/240"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/256"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/1"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/15"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/26"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/26/305/38"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/52"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/69"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/152"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/157"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/159/0"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/161"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/163"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/166"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/168"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/171"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/183"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "276/114/26/304/298/0"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/304/298/147"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/304/298/212"), none, (some ⟨2016, 5, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "276/114/26/305/168"), (some "306/124/37/302/112"), (some ⟨2027, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/172"), (some "295/114/250/275/172/0/273"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/223"), (some "295/114/250/275/172/0/277"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/38"), (some "295/114/250/275/172/0/278"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/52/0"), (some "295/114/250/275/147/0/290"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/52/0"), (some "295/114/250/275/172/0/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/52/112"), (some "295/114/250/275/172/0/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/52/147"), (some "295/114/250/275/172/0/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/52/172"), (some "295/114/250/275/172/0/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/305/52/197"), (some "295/114/250/275/172/0/279"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/69"), (some "295/114/250/275/147/0/291"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/84"), (some "295/114/250/275/147/0/292"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/0"), (some "295/114/250/275/172/0/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/112"), (some "295/114/250/275/172/0/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/147"), (some "295/114/250/275/172/0/280"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/172"), (some "295/114/250/275/147/0/293"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/197"), (some "295/114/250/275/147/0/293"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/92/212"), (some "295/114/250/275/147/0/293"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/99/0"), (some "295/114/250/275/147/0/296"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/99/112"), (some "295/114/250/275/147/0/296"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/99/112"), (some "295/114/250/275/172/0/281"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/0/305/99/147"), (some "295/114/250/275/147/0/296"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/99/172"), (some "295/114/250/275/147/0/296"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/105"), (some "295/114/250/275/172/0/282"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/113"), (some "295/114/250/275/147/0/297"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/130"), (some "295/114/250/275/147/0/300"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/305/130"), (some "295/114/250/275/172/0/283"), (some ⟨2015, 4, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/0/0"), (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/0/112/277/284"), (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/0/304/0/298/0/112/280"), (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/0/147/277"), (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/0/304/0/298/0/172"), (some "295/114/250/275/147/112/273"), (some ⟨2015, 3, 15, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
