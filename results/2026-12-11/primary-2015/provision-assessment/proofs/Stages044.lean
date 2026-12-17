import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/1/298/139"), (some "311/114/272/275/223/277"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/140"), (some "311/114/272/275/223/277"), (some ⟨2015, 6, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/172"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/197"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/212"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/223"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/240"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/256"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/1"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/15"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/26"), (some "311/114/272/275/256/277"), (some ⟨2015, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/143"), (some "311/114/272/275/15/297"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/1/298/145"), (some "311/114/272/275/15/297"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/148"), (some "311/114/272/275/15/297"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/1/298/150"), (some "311/114/272/275/15/297"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/0"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/112"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/147"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/172"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/197"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/212"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/223"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/240"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/256"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/15/298/1"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/15"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/26"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/38"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/52"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/69"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/15/298/84"), (some "311/114/272/275/172"), (some ⟨2015, 4, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/26/298/0"), (some "311/114/272/275/240"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/26/298/112"), (some "311/114/272/275/240"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/26/298/147"), (some "311/114/272/275/240"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/26/298/172"), (some "311/114/272/275/240"), (some ⟨2015, 6, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/38/298/256"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/38/298/1"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/15"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/26"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/38"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/52"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/69"), (some "311/114/95/275/112/281"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"311/114/95/275/112/281", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["310/114/113/305/210"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/38/298/172"), (some "311/114/272/275/212/282"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/38/298/197"), (some "311/114/272/275/212/282"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/38/298/212"), (some "311/114/272/275/212/282"), (some ⟨2015, 5, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/84/298/112"), (some "311/114/128/275/112"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/84/298/172"), (some "311/114/95/275/147/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/147/273", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/84/298/197"), (some "311/114/95/275/147/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/95/275/147/273", ⟨2016, 1, 1, by decide +kernel⟩, ⟨["310/114/113/305/219/197"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/99/298/0"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/112"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/147"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/172"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/197"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/212"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/223"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/240"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/256"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/1"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/15"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/26"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/99/298/38"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/52"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/99/298/69"), (some "311/114/272/275/112/278"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/105/298/0"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/112"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/147"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/172"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/197"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/212"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/223"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/240"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/256"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/105/298/1"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/15"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/26"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/38"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/52"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/69"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/84"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/105/298/92"), (some "311/114/54/275/112/277"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/277", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/252", "310/114/113/304/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/113/298/0"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/113/298/112"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/113/298/147"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/113/298/172"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "310/114/113/304/113/298/197"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/113/298/212"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/113/298/223"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/113/298/240"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/113/298/256"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "310/114/113/304/113/298/1"), (some "311/114/54/275/112/278"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"311/114/54/275/112/278", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["310/114/113/305/254", "310/114/113/304/113"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "310/114/113/304/129/298/0"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/129/298/112"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/129/298/147"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/129/298/172"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/129/298/197"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "310/114/113/304/129/298/212"), (some "311/114/272/275/197"), (some ⟨2015, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
