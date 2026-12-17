import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/138/304/172/298/197"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/212"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/223"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/256"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/1"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/15"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/26"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/38"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/52"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/69"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/84"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/92"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/138/304/172/298/99"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/105"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/113"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/129"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/172/298/130"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/0"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/112"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/147"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/172"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/197"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/212"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/223"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/138/304/197/298/240"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/256"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/197/298/1"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/0"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/112"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/147/0"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/147/112"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/147/147"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/147/172"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/147/197"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/172"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/197"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/138/304/212/298/212"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/304/212/298/223"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/305/212/0"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/138/305/212/112"), (some "311/115/146/302/112"), (some ⟨2016, 3, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/92"), (some "311/115/154/302/223/273"), (some ⟨2016, 10, 1, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/154/302/223/273", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/92"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/99"), (some "311/114/43/302/112/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/105/0"), (some "311/114/43/302/112/277"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/277", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/105/0", "310/114/139/305/105/147", "310/114/139/305/105/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/105/147"), (some "311/114/43/302/112/277"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/277", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/105/0", "310/114/139/305/105/147", "310/114/139/305/105/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/105/172"), (some "311/114/43/302/112/277"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/277", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/105/0", "310/114/139/305/105/147", "310/114/139/305/105/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/105/112"), (some "311/115/154/302/223/277"), (some ⟨2016, 10, 1, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/154/302/223/277", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/105/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/113"), (some "311/114/89/302/112/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .whole⟩, [⟨"311/114/89/302/112/273", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/139/305/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/143"), (some "311/114/43/302/197"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/197", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/139/305/143", "310/114/139/305/145", "310/114/139/305/148", "310/114/139/305/150", "310/114/139/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/145"), (some "311/114/43/302/197"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/197", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/139/305/143", "310/114/139/305/145", "310/114/139/305/148", "310/114/139/305/150", "310/114/139/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/148"), (some "311/114/43/302/197"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/197", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/139/305/143", "310/114/139/305/145", "310/114/139/305/148", "310/114/139/305/150", "310/114/139/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/150"), (some "311/114/43/302/197"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/197", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/139/305/143", "310/114/139/305/145", "310/114/139/305/148", "310/114/139/305/150", "310/114/139/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/152"), (some "311/114/43/302/197"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/197", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["310/114/139/305/143", "310/114/139/305/145", "310/114/139/305/148", "310/114/139/305/150", "310/114/139/305/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/157/172"), (some "311/114/43/302/112/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/157/172", "310/114/139/305/157/212", "310/114/139/305/157/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/157/212"), (some "311/114/43/302/112/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/157/172", "310/114/139/305/157/212", "310/114/139/305/157/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/157/223"), (some "311/114/43/302/112/278"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/278", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/157/172", "310/114/139/305/157/212", "310/114/139/305/157/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/159"), (some "311/114/43/302/112/279"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/43/302/112/279", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/159"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 5, 26, by decide +kernel⟩], 1),
  (⟨(some "310/114/139/305/161"), (some "316/114/93/275/112/273"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/161"), (some "311/114/89/302/112/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/163"), (some "316/114/93/275/112/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/163"), (some "311/114/89/302/112/277"), (some ⟨2015, 10, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/168"), (some "311/115/203/302/172/0"), (some ⟨2016, 6, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/203/302/172/0", ⟨2016, 6, 1, by decide +kernel⟩, ⟨["310/114/139/305/168"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/168"), (some "311/114/125/302/147/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/125/302/147/273", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/139/305/168"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/176"), (some "311/115/203/302/112/273"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/187"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/187"), (some "311/115/154/302/172/273"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/172/273", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/187"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/191"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/192"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/192"), (some "311/115/154/302/172/277"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/172/277", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/192"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/193"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/195"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/198"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/199"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/199"), (some "311/115/154/302/172/278"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/172/278", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/199"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/201"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/202"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/204"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/206"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/207"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/208"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/209"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/209"), (some "311/115/154/302/172/279"), (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [⟨"311/115/154/302/172/279", ⟨2016, 4, 6, by decide +kernel⟩, ⟨["310/114/139/305/209"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/210"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/213"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/214"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/139/305/215"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/216"), (some "311/115/203/302/112/277"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/203/302/112/277", ⟨2016, 5, 2, by decide +kernel⟩, ⟨["310/114/139/305/216"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/217"), (some "311/115/203/302/112/278"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/203/302/112/278", ⟨2016, 5, 2, by decide +kernel⟩, ⟨["310/114/139/305/217"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/218"), (some "311/115/203/302/112/279"), (some ⟨2016, 5, 2, by decide +kernel⟩), none, .whole⟩, [⟨"311/115/203/302/112/279", ⟨2016, 5, 2, by decide +kernel⟩, ⟨["310/114/139/305/218"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/139/305/219"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/220"), (some "311/115/203/302/147"), (some ⟨2016, 7, 21, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/235"), (some "311/114/43/302/212/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/236"), (some "311/114/43/302/172"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/236"), (some "311/114/43/302/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/243"), none, (some ⟨2016, 4, 6, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/243"), none, (some ⟨2016, 6, 30, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/139/305/243"), (some "311/114/43/302/147/273"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/43/302/147/273", ⟨2015, 5, 26, by decide +kernel⟩, ⟨["310/114/139/305/243", "310/114/139/304/147"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
