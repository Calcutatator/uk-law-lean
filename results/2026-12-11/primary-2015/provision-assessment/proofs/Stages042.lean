import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/105/304/298/1"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/15"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/26"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/38"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/52"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/69"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/84"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/105/304/298/92"), (some "311/114/109/302/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/134"), (some "316/117/253/275/112"), (some ⟨2018, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/138"), (some "316/117/253/275/112"), (some ⟨2018, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/139"), (some "316/117/253/275/112"), (some ⟨2018, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/140"), (some "316/117/253/275/112"), (some ⟨2018, 9, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/0"), (some "311/114/95/275/112/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"311/114/95/275/112/273", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "310/114/113/305/112"), (some "311/114/272/275/15/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/147"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/172"), (some "311/114/272/275/212/277"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/197"), (some "311/114/272/275/212/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/212"), (some "311/114/272/275/15/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/223"), (some "311/114/272/275/15/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/240/0"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/240/147"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/240/172"), (some "311/114/272/275/223/273"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/256"), (some "311/114/272/275/256/273"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/1"), (some "311/114/272/275/15/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/15"), (some "311/114/272/275/15/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/26"), (some "311/114/272/275/15/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/52"), (some "311/114/272/275/212/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/69"), (some "311/114/95/275/112/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/277", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/69"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/92"), (some "311/114/95/275/112/278"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/278", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/92"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/99"), (some "311/114/95/275/112/279"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/279", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/99", "310/114/113/304/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/305/105"), (some "311/116/158/275/112/273"), (some ⟨2017, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/105"), (some "311/115/4/275/112/273"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/105"), (some "311/114/95/275/112/280"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/157"), (some "311/114/272/275/15/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/159"), (some "311/114/272/275/15/283"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/161"), (some "311/114/272/275/15/284"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/163"), (some "311/114/272/275/15/289"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/166"), (some "311/114/272/275/1/273"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/168"), (some "311/114/272/275/1/277"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/168"), (some "311/114/272/275/15/290"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/171"), (some "311/114/272/275/1/278"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/171"), (some "311/114/272/275/15/291"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/173"), (some "311/114/272/275/15/292"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/176"), (some "311/114/272/275/15/293"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/185"), (some "311/114/272/275/212/280"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/187"), (some "311/114/272/275/212/281"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/193"), (some "311/114/272/275/112/273"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/195"), (some "311/114/272/275/15/296"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/199/277"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/199/281"), (some "311/114/272/275/223/277"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/199/282"), (some "311/114/272/275/15/297"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/201/273"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/202"), (some "311/114/272/275/112/277"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/209"), (some "311/114/272/275/240"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/210"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/305/210/278"), (some "311/114/272/275/212/282"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/215"), (some "311/114/272/275/147/273"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/216"), (some "311/114/272/275/147/277"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/219/0"), (some "311/114/95/275/112/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/282", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/0", "310/114/113/305/219/112", "310/114/113/305/219/147", "310/114/113/305/219/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/219/112"), (some "311/114/95/275/112/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/282", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/0", "310/114/113/305/219/112", "310/114/113/305/219/147", "310/114/113/305/219/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/219/147"), (some "311/114/95/275/112/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/282", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/0", "310/114/113/305/219/112", "310/114/113/305/219/147", "310/114/113/305/219/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/219/172"), (some "311/114/95/275/112/282"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/282", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/0", "310/114/113/305/219/112", "310/114/113/305/219/147", "310/114/113/305/219/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/219/197"), (some "311/114/128/275/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/219/197"), (some "311/114/95/275/147/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/95/275/147/273", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/305/221"), (some "311/114/272/275/212/283"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/222"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/224"), (some "311/114/272/275/212/284"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/225"), (some "311/114/95/275/112/283"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/112/283", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/228"), (some "311/114/272/275/212/289"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/229"), (some "311/116/142/275/112/273"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/231"), (some "311/116/142/275/112/277"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/233"), (some "311/116/142/275/112/278"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/235"), (some "311/114/272/275/147/278"), (some ⟨2015, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/236"), (some "311/114/272/275/212/290"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/238"), (some "311/114/272/275/212/291"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/241"), (some "311/114/272/275/212/292"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/243"), (some "311/114/272/275/212/293"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/245"), (some "311/114/272/275/212/296"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/250"), (some "311/114/54/275/112/273"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/273", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/250", "310/114/113/305/251"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/251"), (some "311/114/54/275/112/273"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/273", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/250", "310/114/113/305/251"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/252"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/254"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/257"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/257"), (some "311/114/272/275/212/297"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/305/259"), (some "311/115/127/275/112"), (some ⟨2016, 3, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/115/127/275/112", ⟨2016, 3, 2, by decide +kernel⟩, ⟨["310/114/113/305/259"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 2, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/262"), (some "311/114/272/275/212/300"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/263"), (some "311/114/95/275/147/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/147/277", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/113/305/263"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/264"), (some "311/114/95/275/147/278"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/147/278", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/113/305/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/305/266"), (some "311/114/272/275/212/301"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/13"), (some "311/116/158/275/112/277"), (some ⟨2017, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/305/16/147"), (some "311/116/158/275/112/278"), (some ⟨2017, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/0"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/112"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/147"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/172"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/0/298/197"), (some "311/114/272/275/212/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
