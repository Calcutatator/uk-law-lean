import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/256/298/233"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/235"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/236"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/238"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/239"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/241"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/243"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/245"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/247"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/248"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/249"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/250"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/256/298/251"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/256/298/252"), (some "311/114/43/302/147/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/30", "310/114/139/305/31", "310/114/139/305/32", "310/114/139/305/33", "310/114/139/305/34", "310/114/139/304/256"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/304/1/298/0"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/112"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/147"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/172"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/197"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/212"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/223"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/240"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/256"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/1"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/1/298/15"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/1/298/26"), (some "311/115/6/302/172/281"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/0"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/112"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/147"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/172"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/197"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/212"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/223"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/240"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/256"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/1"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/304/15/298/15"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/26"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/38"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/304/15/298/52"), (some "311/114/89/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/251/172"), (some "311/123/141/302/112"), (some ⟨2024, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/123/141/302/112", ⟨2024, 3, 4, by decide +kernel⟩, ⟨["310/114/139/305/251/172"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/143/305/197"), (some "311/115/258/302/112/273"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/115/258/302/112/273", ⟨2016, 9, 26, by decide +kernel⟩, ⟨["310/114/143/305/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 9, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/143/304/298/0"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/304/298/112"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/304/298/147"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/304/298/172"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/304/298/197"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/304/298/212"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/143/304/298/223"), (some "311/115/258/302/112/277"), (some ⟨2016, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/143/305/0"), (some "311/114/59/302/147/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/59/302/147/273", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/143/305/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/143/305/112"), (some "311/114/59/302/112/273"), (some ⟨2015, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/59/302/112/273", ⟨2015, 6, 25, by decide +kernel⟩, ⟨["310/114/143/305/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 25, by decide +kernel⟩], 1),
  (⟨(some "310/114/143/305/147"), (some "311/114/59/302/147/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/59/302/147/277", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/143/305/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/143/305/172"), (some "311/114/59/302/112/277"), (some ⟨2015, 6, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/59/302/112/277", ⟨2015, 6, 25, by decide +kernel⟩, ⟨["310/114/143/305/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 25, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/161"), (some "311/115/232/302/112/273"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/115/232/302/112/273", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/148/305/161"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 8, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/163"), (some "311/115/232/302/112/277"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"311/115/232/302/112/277", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/148/305/163"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 8, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/166"), (some "311/115/232/302/112/278"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"311/115/232/302/112/278", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/148/305/166"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 8, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/171"), (some "311/115/232/302/112/279"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/115/232/302/112/279", ⟨2016, 8, 8, by decide +kernel⟩, ⟨["310/114/148/305/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 8, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/112/298/0"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/112"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/147"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/148/304/112/298/172"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/197"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/212"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/223"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/240"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/256"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/1"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/15"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/26"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/38"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/52"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/69"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/148/304/112/298/84"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/92"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/99"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/105"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/113"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/129"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/130"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/131"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/134"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/138"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/139"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/112/298/140"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/148/304/112/298/143"), (some "311/115/232/302/112/280"), (some ⟨2016, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/197/298/15"), (some "311/115/136/302/112/273"), (some ⟨2016, 3, 17, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/197/298/69"), (some "311/115/136/302/112/277"), (some ⟨2016, 3, 17, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/304/197/298/140/147"), (some "311/115/136/302/112/278"), (some ⟨2016, 3, 17, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/148/305/204"), (some "311/114/101/302/112"), (some ⟨2015, 10, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/101/302/112", ⟨2015, 10, 29, by decide +kernel⟩, ⟨["310/114/148/305/204"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/148/305/195"), (some "311/114/90/302/112/273"), (some ⟨2015, 10, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/90/302/112/273", ⟨2015, 10, 15, by decide +kernel⟩, ⟨["310/114/148/305/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/199"), (some "311/114/90/302/112/277"), (some ⟨2015, 10, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/90/302/112/277", ⟨2015, 10, 15, by decide +kernel⟩, ⟨["310/114/148/305/199"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/201"), (some "311/114/90/302/147"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/90/302/147", ⟨2015, 11, 1, by decide +kernel⟩, ⟨["310/114/148/305/201"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/202"), (some "311/114/90/302/112/278"), (some ⟨2015, 10, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/90/302/112/278", ⟨2015, 10, 15, by decide +kernel⟩, ⟨["310/114/148/305/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/305/0"), (some "311/114/66/302/112/273"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/66/302/112/273", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/299/0", "310/114/148/305/0", "310/114/148/305/112", "310/114/148/305/147", "310/114/148/305/172", "310/114/148/305/197", "310/114/148/305/212", "310/114/148/305/223", "310/114/148/305/240", "310/114/148/305/256", "310/114/148/305/1", "310/114/148/305/15", "310/114/148/305/26", "310/114/148/305/38"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/148/305/112"), (some "311/114/66/302/112/273"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/66/302/112/273", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/299/0", "310/114/148/305/0", "310/114/148/305/112", "310/114/148/305/147", "310/114/148/305/172", "310/114/148/305/197", "310/114/148/305/212", "310/114/148/305/223", "310/114/148/305/240", "310/114/148/305/256", "310/114/148/305/1", "310/114/148/305/15", "310/114/148/305/26", "310/114/148/305/38"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/148/305/223"), (some "311/114/66/302/112/273"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"311/114/66/302/112/273", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/299/0", "310/114/148/305/0", "310/114/148/305/112", "310/114/148/305/147", "310/114/148/305/172", "310/114/148/305/197", "310/114/148/305/212", "310/114/148/305/223", "310/114/148/305/240", "310/114/148/305/256", "310/114/148/305/1", "310/114/148/305/15", "310/114/148/305/26", "310/114/148/305/38"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
