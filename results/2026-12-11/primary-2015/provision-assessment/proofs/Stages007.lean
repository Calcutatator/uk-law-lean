import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/172/298/26"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/38"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/52"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/69"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/84"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/92"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/99"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/105"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/113"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/129"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/130"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/172/298/131"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/69"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/84/0"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/84/147"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/92"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/99"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/105"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 2),
  (⟨(some "274/114/172/304/197/298/131"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/140"), (some "316/116/205/275/147/280"), (some ⟨2017, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/0"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/112"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/147"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/172"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/197"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/212"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/223"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/240"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/256"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/1"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/15"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/26"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/38"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/52"), (some "316/115/201/275/172/273"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/84/0"), (some "316/115/201/275/172/277"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/84/112"), (some "316/115/201/275/172/277"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/99"), (some "316/115/201/275/172/278"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/105"), (some "316/115/201/275/172/279"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/113"), (some "316/115/201/275/172/280"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/129/0"), (some "316/115/201/275/172/281"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/129/112/273"), (some "316/115/201/275/172/281"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/129/112/277"), (some "316/115/201/275/172/281"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/130"), (some "316/115/201/275/172/282"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/131"), (some "316/115/201/275/172/283"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/134"), (some "316/115/201/275/172/284"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/115/201/275/172/289"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/172/304/197/298/139"), (some "316/115/201/275/172/290"), (some ⟨2016, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/0"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/112"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/147"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/172"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/197"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/212"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/223"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/240"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/256"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/1"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/15"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/26"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/38"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/52"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/69"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/84"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/92"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/99"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/105"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/113"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/129"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/130"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/131"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/134"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/197/298/138"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/139"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/197/298/140"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/212"), (some "316/117/7/275/112/277"), (some ⟨2018, 10, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"316/117/7/275/112/277", ⟨2018, 10, 22, by decide +kernel⟩, ⟨["274/114/172/304/212"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/212"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/223/298/0"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/112"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/147"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/172"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/197"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/212"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/223"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/223/298/240"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/304/223/298/256"), (some "274/114/172/305/209/112/273"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/112/273", ⟨2015, 9, 6, by decide +kernel⟩, ⟨["274/114/172/305/206"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/305/0"), (some "274/114/172/305/209/0/273"), (some ⟨2015, 7, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/172/305/209/0/273", ⟨2015, 7, 6, by decide +kernel⟩, ⟨["274/114/172/299/0", "274/114/172/305/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 7, 6, by decide +kernel⟩], 1),
  (⟨(some "274/114/172/305/112"), (some "316/114/111/275/197/273"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"316/114/111/275/197/273", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["274/114/172/305/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/305/112"), (some "274/114/172/305/209/172/273"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/172/305/147"), (some "316/114/111/275/112"), (some ⟨2016, 1, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/147"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/172"), (some "316/114/96/275/112/273"), (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/172"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/197"), (some "316/120/223/302/112/273"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/197"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/212"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
