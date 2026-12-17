import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/148/304/172/298/129"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/130"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/131"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/134"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/138"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/139"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/140"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/143"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/145"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/148"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/150"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/152"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/148/304/172/298/159"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/161"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/163"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/148/304/172/298/166"), (some "311/114/66/302/112/284"), (some ⟨2015, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/66/302/112/284", ⟨2015, 7, 31, by decide +kernel⟩, ⟨["310/114/148/304/172"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "310/114/163/305/0"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/112"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/147"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/172"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/197"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/212"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/223"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/305/240"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/0/298/0"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/112"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/147"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/172"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/197"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/212"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/223"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/240"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/256"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/1"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/15"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/26"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/0/298/38"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/52"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/69"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/84"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/92"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/99"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/105"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/113"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/129"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/130"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/131"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/134"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/0/298/138"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/139"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/140"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/143"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/145"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/148"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/150"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/152"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/157"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/159"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/161"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/163"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/0/298/166"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/168"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/171"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/173"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/176"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/180"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/183"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/185"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/0/298/187"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/0"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/112"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/147"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/112/298/172"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/197"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/212"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/223"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/240"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/256"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/1"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/15"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/26"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/112/298/38"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/0"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/112"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/163/304/147/298/147"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/172"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/197"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/212"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/223"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/240"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/256"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/1"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/15"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/26"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/38"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/163/304/147/298/52"), (some "311/115/222/302/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
