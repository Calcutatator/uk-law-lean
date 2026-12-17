import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/38/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/38/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/52/298/240"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/304/52/298/256"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/69/298/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/69/298/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/0"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/112"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/147"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/172"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/197"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/212"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/223"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/304/84/298/240"), (some "311/114/97/275/147/277/285"), (some ⟨2015, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/0"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/112"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/147"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/172"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/197"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/212"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/223"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/26"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/38"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/52"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/69"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/84"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/92"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/112/305/99"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/105"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/113"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/129"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/112/305/130"), none, (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/147/305/0"), (some "311/114/242/302/112"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/147/305/112"), (some "311/114/242/302/112"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/147/305/147"), (some "311/114/242/302/112"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/147/305/172"), (some "311/114/242/302/112"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/129"), (some "311/114/265/302/147"), (some ⟨2015, 4, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/265/302/147", ⟨2015, 4, 13, by decide +kernel⟩, ⟨["310/114/212/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 13, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/130/1"), (some "311/114/265/302/112"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/265/302/112", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["310/114/212/305/130/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/138"), (some "311/114/94/275/112"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/212/305/139"), (some "311/114/91/302/112"), (some ⟨2015, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"311/114/91/302/112", ⟨2015, 9, 18, by decide +kernel⟩, ⟨["310/114/212/305/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/212/305/139"), (some "311/114/265/302/172/273"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/148"), (some "311/114/265/302/172/277"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/277", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/150/112"), (some "311/114/265/302/172/278"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/278", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/150/112", "310/114/212/305/150/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/150/172"), (some "311/114/265/302/172/278"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/278", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/150/112", "310/114/212/305/150/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/152"), (some "311/114/265/302/172/279"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/279", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/157"), (some "311/114/265/302/172/280"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/280", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/157"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/159"), (some "311/114/265/302/172/281"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/265/302/172/281", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/212/305/159"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/212/305/163"), (some "310/114/212/305/201/112/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/166"), (some "310/114/212/305/201/112/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/168"), (some "310/114/212/305/201/112/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/173"), (some "310/114/212/305/201/112/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/212/305/185"), (some "310/114/212/305/201/112/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/187"), (some "310/114/212/305/201/112/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/305/191"), (some "310/114/212/305/201/112/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/304/197/298/26"), (some "311/114/94/275/112"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/304/197/298/38"), (some "311/114/94/275/112"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/304/197/298/52"), (some "311/114/94/275/112"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/304/212"), (some "311/114/91/302/112"), (some ⟨2015, 9, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"311/114/91/302/112", ⟨2015, 9, 18, by decide +kernel⟩, ⟨["310/114/212/305/139"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/212/304/212"), (some "311/114/265/302/172/273"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/212/304/223"), (some "310/114/212/305/201/112/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/223/305/140"), (some "311/116/151/302/112"), (some ⟨2017, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/116/151/302/112", ⟨2017, 4, 5, by decide +kernel⟩, ⟨["310/114/223/305/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/201"), (some "311/116/13/302/112"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"311/116/13/302/112", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["310/114/223/305/201"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/130"), (some "310/114/223/305/208/147"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/147", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/299/147", "310/114/223/305/130"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/305/131"), (some "316/114/271/302/112"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"316/114/271/302/112", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/299/172", "310/114/223/305/131", "310/114/223/305/134", "310/114/223/305/138"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/131"), (some "311/114/194/302/147/273"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/194/302/147/273", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/131"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/134"), (some "316/114/271/302/112"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"316/114/271/302/112", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/299/172", "310/114/223/305/131", "310/114/223/305/134", "310/114/223/305/138"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/134"), (some "311/114/194/302/112/277"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/194/302/112/277", ⟨2015, 3, 5, by decide +kernel⟩, ⟨["310/114/223/305/134"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/138"), (some "316/114/271/302/112"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"316/114/271/302/112", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/299/172", "310/114/223/305/131", "310/114/223/305/134", "310/114/223/305/138"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/138"), (some "311/114/194/302/112/278"), (some ⟨2015, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/194/302/112/278", ⟨2015, 3, 5, by decide +kernel⟩, ⟨["310/114/223/305/138"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/139"), (some "311/114/234/302/112"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/234/302/112", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/139"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/143"), (some "311/114/234/302/147"), (some ⟨2015, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/234/302/147", ⟨2015, 7, 14, by decide +kernel⟩, ⟨["310/114/223/305/143"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/223/305/150"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/152"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/159"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/161"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/223/305/163"), (some "310/114/223/305/208/197/280"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"310/114/223/305/208/197/280", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/150", "310/114/223/305/152", "310/114/223/305/159", "310/114/223/305/161", "310/114/223/305/163", "310/114/223/304/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/168"), (some "310/114/223/305/208/223/273"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/223/273", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["310/114/223/305/168", "310/114/223/305/171", "310/114/223/304/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/171"), (some "310/114/223/305/208/223/273"), (some ⟨2016, 6, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/223/273", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["310/114/223/305/168", "310/114/223/305/171", "310/114/223/304/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/173"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/176"), (some "311/114/194/302/147/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/194/302/147/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/180"), (some "311/114/194/302/147/278"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"311/114/194/302/147/278", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/180"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/183"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/185"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/187"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/191"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/192"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1),
  (⟨(some "310/114/223/305/193"), (some "310/114/223/305/208/223/277"), (some ⟨2015, 4, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"310/114/223/305/208/223/277", ⟨2015, 4, 12, by decide +kernel⟩, ⟨["310/114/223/305/173", "310/114/223/305/183", "310/114/223/305/185", "310/114/223/305/187", "310/114/223/305/191", "310/114/223/305/192", "310/114/223/305/193", "310/114/223/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 12, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
