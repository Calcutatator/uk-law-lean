import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/105/298/256"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/105/298/1"), (some "295/114/149/275/112/0/296"), (some ⟨2015, 7, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/0"), (some "295/116/185/275/197/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/197"), (some "295/116/185/275/197/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/130"), (some "295/116/185/275/197/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/0"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "294/114/197/304/113/298/212"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/223"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/240"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/256"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/1"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/197/304/113/298/15"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/26"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/38"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/52"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/69"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/84"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/92"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/99"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/105"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/113"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/197/304/113/298/129"), (some "295/116/185/275/197/277"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/0"), (some "295/115/170/275/112/273"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/273", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/112"), (some "295/115/170/275/112/277"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/277", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/147"), (some "295/115/170/275/112/278"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/278", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/172"), (some "295/115/170/275/112/279"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/279", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/172"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/197"), (some "295/115/170/275/112/280"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/280", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/212/0"), (some "295/115/170/275/112/281"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/281", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/212/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/212/112"), (some "295/114/155/275/147/273"), (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/212/147"), (some "295/114/155/275/147/273"), (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/143"), (some "295/114/153/275/112/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/145"), (some "295/114/153/275/112/277"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/148"), (some "295/115/184/275/112"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/184/275/112", ⟨2016, 12, 30, by decide +kernel⟩, ⟨["294/114/256/305/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 30, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/150"), (some "295/114/153/275/112/278"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/152"), (some "295/114/153/275/112/279"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/157"), (some "295/114/153/275/112/280"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/159"), (some "295/114/153/275/112/281"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/161"), (some "295/114/153/275/112/282"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/166/0"), (some "295/114/162/275/112/273"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/273", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/166/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/166/112"), (some "295/114/162/275/112/277"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/277", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/166/112"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/168"), (some "295/114/162/275/112/278"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/278", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/168"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/171"), (some "295/114/162/275/112/279"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/279", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/173"), (some "295/114/162/275/112/280"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/280", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/173"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/176"), (some "295/114/179/275/147/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/185"), (some "295/114/162/275/112/281"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/281", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/185"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/187"), (some "295/114/162/275/112/282"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/282", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/191"), (some "295/114/162/275/112/283"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/283", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/191"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/192"), (some "295/114/162/275/112/284"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/114/162/275/112/284", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/192"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 2, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/193"), (some "295/115/48/275/112/273"), (some ⟨2016, 3, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/195"), (some "295/115/48/275/172/273"), (some ⟨2016, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/199"), (some "295/115/48/275/172/277"), (some ⟨2016, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/202"), (some "295/115/170/275/112/282"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/282", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/202"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/204"), (some "295/115/48/275/172/278"), (some ⟨2016, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/206"), (some "295/115/178/275/112/273"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/207"), (some "295/115/178/275/112/277"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/208"), (some "295/115/178/275/112/278"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/209"), (some "295/115/178/275/112/279"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/210"), (some "295/115/178/275/112/280"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/213"), (some "295/115/178/275/112/281"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/214"), (some "295/115/178/275/112/282"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/215"), (some "295/115/178/275/112/283"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/216"), (some "295/115/178/275/112/284"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/217"), (some "295/115/178/275/112/289"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/115/178/275/112/290"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/256/305/218/112/283"), (some "295/114/155/275/112/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "295/115/178/275/112/291"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/256/305/219/112/279"), (some "295/114/162/275/112/289"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/289", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/219/112/279", "294/114/256/305/219/147/279"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/219/147/279"), (some "295/114/162/275/112/289"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/289", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/219/112/279", "294/114/256/305/219/147/279"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "295/115/178/275/112/292"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "294/114/256/305/220/197/273"), (some "295/114/162/275/112/290"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/290", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/220/197/273"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/221"), (some "295/115/178/275/112/293"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/222/0"), (some "295/114/155/275/112/277"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/222/112"), (some "295/114/162/275/112/291"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/291", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/222/112", "294/114/256/305/222/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/222/147"), (some "295/114/162/275/112/291"), (some ⟨2015, 11, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/114/162/275/112/291", ⟨2015, 11, 2, by decide +kernel⟩, ⟨["294/114/256/305/222/112", "294/114/256/305/222/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/224"), (some "295/115/178/275/112/296"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/225"), (some "295/115/178/275/112/297"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/228"), (some "295/115/178/275/112/300"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/229"), (some "295/115/178/275/112/301"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/231"), (some "295/115/178/275/112/303"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/233"), (some "295/115/178/275/112/307"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/235"), (some "295/115/178/275/112/308"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/236"), (some "295/115/137/275/112/273"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/137/275/112/273", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["294/114/256/305/236"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/238"), (some "295/115/137/275/112/277"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/137/275/112/277", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["294/114/256/305/238"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "294/114/256/305/239"), (some "295/115/137/275/112/278"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/137/275/112/278", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["294/114/256/305/239"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/241"), (some "295/115/137/275/112/279"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/137/275/112/279", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["294/114/256/305/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/243"), (some "295/115/137/275/112/280"), (some ⟨2016, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"295/115/137/275/112/280", ⟨2016, 7, 1, by decide +kernel⟩, ⟨["294/114/256/305/243"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "294/114/256/305/252"), (some "295/115/48/275/147/273"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/261"), (some "295/115/170/275/112/283"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"295/115/170/275/112/283", ⟨2016, 10, 31, by decide +kernel⟩, ⟨["294/114/256/305/261"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "294/114/256/305/262"), (some "295/115/48/275/147/277"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/263"), (some "295/114/179/275/112/273"), (some ⟨2016, 1, 29, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/264"), (some "295/114/155/275/147/277"), (some ⟨2015, 9, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/266"), (some "295/114/179/275/112/277"), (some ⟨2016, 1, 29, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/9"), (some "295/115/170/275/112/284"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/10"), (some "295/115/170/275/112/289"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "294/114/256/305/10"), (some "295/115/48/275/172/279"), (some ⟨2016, 4, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
