import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/212"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/223"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/240"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/256"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/1"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/15"), (some "316/114/111/275/147/273"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/15"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/26"), (some "316/114/111/275/147/277"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/26"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/38"), (some "316/114/111/275/147/278"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/38"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/52"), (some "316/114/111/275/147/279"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/52"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/69"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/69/0"), (some "316/114/111/275/172/273"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/69/112"), (some "316/114/111/275/172/273"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/69/147"), (some "316/114/111/275/197/277"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, [⟨"316/114/111/275/197/277", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["274/114/172/305/69/147"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "274/114/172/305/84"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/92"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/92"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/99"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/99"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/105"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/105"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/113"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/113"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/129"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/129"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/130"), (some "316/115/201/275/112/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/130"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/131"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/134"), (some "316/115/201/275/147/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/134"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/138"), (some "316/115/201/275/147/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/138"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/139"), (some "316/115/201/275/147/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/139"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/140"), (some "316/115/201/275/147/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/140"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/143"), (some "316/115/201/275/197/273"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/143"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/145"), (some "316/115/201/275/197/273"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/145"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/148"), (some "316/115/201/275/197/273"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/148"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/150"), (some "316/114/111/275/147/280"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/150"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/152"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/152"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/157"), (some "316/115/201/275/147/277"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/157"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/157"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/159"), (some "316/115/201/275/147/277"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/159"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/159"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/161"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/163"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/163"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/166"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/166"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/168"), (some "316/115/201/275/197/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/168"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/171"), (some "316/116/205/275/147/273"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/171"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/173"), (some "316/114/111/275/172/277"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/173"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/176"), (some "316/114/111/275/172/278"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/176"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/180"), (some "316/114/111/275/172/279"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/180"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/183"), (some "316/115/201/275/197/278"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/183"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/185"), (some "316/115/201/275/197/278"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/185"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/187"), (some "316/115/201/275/197/278"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/187"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/191"), (some "316/115/201/275/197/278"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/191"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/192"), (some "316/116/205/275/147/277"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/192"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/193"), (some "316/116/205/275/147/277"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/193"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/195"), (some "316/115/201/275/112/277"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/195"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/305/198"), (some "316/116/205/275/147/278"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/198"), (some "316/115/201/275/147/278"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/198"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/199"), (some "316/116/205/275/147/279"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/199"), (some "316/115/201/275/172"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/199"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/201"), (some "316/117/7/275/112/273"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/201"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/202"), (some "316/117/7/275/112/273"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/202"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/204"), (some "316/116/205/275/112"), (some ⟨2017, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/204"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
