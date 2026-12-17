import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/0/298/130"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/131"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/134"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/138"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/139"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/140"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/143"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/145"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/148"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/150"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/152"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/157"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/0/298/159"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/161"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/163"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/166"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/168"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/171"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/0/298/173"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/112/298/0"), (some "274/114/197/305/213/0/282"), (some ⟨2015, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/197/305/213/0/282", ⟨2015, 8, 5, by decide +kernel⟩, ⟨["274/114/197/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 8, 5, by decide +kernel⟩], 1),
  (⟨(some "274/114/197/304/112/298/112"), (some "274/114/197/305/213/0/282"), (some ⟨2015, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/197/305/213/0/282", ⟨2015, 8, 5, by decide +kernel⟩, ⟨["274/114/197/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 8, 5, by decide +kernel⟩], 1),
  (⟨(some "274/114/197/304/112/298/147"), (some "274/114/197/305/213/0/282"), (some ⟨2015, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/197/305/213/0/282", ⟨2015, 8, 5, by decide +kernel⟩, ⟨["274/114/197/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 8, 5, by decide +kernel⟩], 1),
  (⟨(some "274/114/197/304/112/298/172"), (some "274/114/197/305/213/0/282"), (some ⟨2015, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/197/305/213/0/282", ⟨2015, 8, 5, by decide +kernel⟩, ⟨["274/114/197/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 8, 5, by decide +kernel⟩], 1),
  (⟨(some "274/114/197/304/112/298/197"), (some "274/114/197/305/213/0/282"), (some ⟨2015, 8, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/197/305/213/0/282", ⟨2015, 8, 5, by decide +kernel⟩, ⟨["274/114/197/304/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 8, 5, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/147/298/0"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/112"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/172"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/212"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/240"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/1"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/15"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/26"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/84"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/92"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/99"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/105"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/147/298/113"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/130"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/131"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/147/298/0"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/112"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/147"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/172"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/197"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/212"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/223"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/240"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/256"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/147/298/1"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/15"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/26"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/38"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/52"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/69"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/84"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/92"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/99"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/105"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/113"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/129"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/147/298/130"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/147/298/131"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/0"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/112"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/147"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/172"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/197"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/212"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/223"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/240"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/256"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/1"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/197/304/172/298/15"), (some "316/114/88/275/112"), (some ⟨2015, 9, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/197/304/172/298/0"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/112"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/147"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/172"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/197"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/212"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/223"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/240"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/256"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/1"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/197/304/172/298/15"), (some "274/114/197/305/213/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/212/305/0"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/112"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/147"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/172"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/197"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/212"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/223"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/240"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/256"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/1"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/15"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/212/305/26"), (some "274/114/212/305/191/112"), (some ⟨2015, 11, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
