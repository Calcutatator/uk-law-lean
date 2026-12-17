import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/143"), (some "316/114/98/275/112/289"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/289", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/143"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/145"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/145"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/148"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/148"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/150"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/150"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/152"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/152"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/157"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/157"), (some "274/114/112/305/207/0/277"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/159"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/159"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/161"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/161"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/163"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/163"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/166"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/166"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/168"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/168"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/171"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/171"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/173"), (some "274/114/112/305/207/0/277"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/0"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/112"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/147"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/172"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/197"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/212"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/173/223"), (some "316/114/98/275/112/290"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/290", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/173/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/173/240"), (some "316/114/98/275/112/291"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/291", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/173/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/176"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/176"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/180"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/180"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/183"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/183"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/185"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/185"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/187"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/187"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/191"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/191"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/192"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/192"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/193"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/193"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/195"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/195"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/198"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/198"), (some "274/114/112/305/207/0/277"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/199"), (some "316/114/98/275/112/292"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/292", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/199"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/199"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/201"), (some "316/114/98/275/112/293"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/293", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/201"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/201"), (some "274/114/112/305/207/0/277"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/202"), (some "274/114/112/305/207/0/273"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/204"), (some "274/114/112/305/207/0/273"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/206"), (some "274/114/112/305/207/0/273"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/207"), (some "274/114/112/305/207/0/273"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/208"), (some "274/114/112/305/207/0/273"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/0/298/0"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/0/298/112"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/0/298/147"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/0/298/0"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/0/298/112"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/0/298/147"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/0"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/112"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/147"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/172"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/112/298/197"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/212"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/223"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/240"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/256"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/1"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/15"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/26"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/38"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/52"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/69"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/84"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/112/298/92"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/99"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/105"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/113"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/129"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/130"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/131"), (some "316/114/98/275/112/296"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/296", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/304/112/298/0"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/112"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/147"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/172"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/197"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
