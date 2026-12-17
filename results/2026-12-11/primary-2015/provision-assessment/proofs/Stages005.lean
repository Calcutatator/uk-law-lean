import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/148"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/150"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/152"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/157"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/159"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/161"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/0"), (some "316/114/98/275/112/273"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/273", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/0"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/112"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/147"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/172"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/197"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/197"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/212"), (some "316/114/98/275/112/277"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/277", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/212"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/0"), (some "274/114/147/305/138/0"), (some ⟨2015, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/147/305/112"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/147"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/172"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/197"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/212"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/223"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/240"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/256"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/147/305/1"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/15"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/26"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/38"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/52"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/69"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/84"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/92"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/99"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/105"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/113"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "274/114/147/305/129"), (some "274/114/147/305/138/112"), (some ⟨2015, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"274/114/147/305/138/112", ⟨2015, 6, 29, by decide +kernel⟩, ⟨["274/114/147/305/1", "274/114/147/305/52", "274/114/147/305/69", "274/114/147/305/84", "274/114/147/305/92", "274/114/147/305/99", "274/114/147/305/105", "274/114/147/305/113", "274/114/147/305/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 6, 29, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/147/305/130"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/131"), (some "274/114/147/305/138/147"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/147/305/134"), (some "274/114/147/305/138/0"), (some ⟨2015, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/147/305/138"), (some "274/114/147/305/138/0"), (some ⟨2015, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/147/305/139"), (some "274/114/147/305/138/0"), (some ⟨2015, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/147/305/197"), (some "316/114/118/275/112/273"), (some ⟨2016, 1, 4, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/118/275/112/273", ⟨2016, 1, 4, by decide +kernel⟩, ⟨["274/114/147/305/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/212"), (some "316/114/118/275/112/277"), (some ⟨2016, 1, 4, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/118/275/112/277", ⟨2016, 1, 4, by decide +kernel⟩, ⟨["274/114/147/305/212"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/223"), (some "316/114/118/275/112/278"), (some ⟨2016, 1, 4, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/118/275/112/278", ⟨2016, 1, 4, by decide +kernel⟩, ⟨["274/114/147/305/223"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/240"), (some "316/114/118/275/112/279"), (some ⟨2016, 1, 4, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/118/275/112/279", ⟨2016, 1, 4, by decide +kernel⟩, ⟨["274/114/147/305/240"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/256"), (some "316/114/87/275/112/279"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/279", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/256"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/15"), (some "316/114/87/275/112/280"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/280", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/15"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/26"), (some "316/114/87/275/112/281"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/281", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/26"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/147/305/38"), (some "316/114/118/275/112/280"), (some ⟨2016, 1, 4, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/118/275/112/280", ⟨2016, 1, 4, by decide +kernel⟩, ⟨["274/114/147/305/38"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/130"), (some "316/114/87/275/112/282"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/282", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/130"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/131"), (some "316/114/87/275/112/283"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/283", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/131"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/112"), (some "316/114/87/275/112/273"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/273", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/147"), (some "316/114/87/275/112/277"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/277", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/147/305/172"), (some "316/114/87/275/112/278"), (some ⟨2015, 10, 5, by decide +kernel⟩), none, .whole⟩, [⟨"316/114/87/275/112/278", ⟨2015, 10, 5, by decide +kernel⟩, ⟨["274/114/147/305/172"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "274/114/172/305/147"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/223"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/240"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/256"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/1"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/305/84"), (some "316/119/29/275/112/273"), (some ⟨2020, 12, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/0/298/112"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/147"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/172"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/197"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/223"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/240"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/256"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/0"), (some "316/114/96/275/112/277"), (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/0"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/112"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/147"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/172"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/0/298/197"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/212"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/223"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/240"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/0/298/256"), (some "274/114/172/305/209/112/277"), (some ⟨2015, 9, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/0"), (some "316/120/223/302/112/277"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/112"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/147"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/172"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/197"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/212"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/223"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/172/304/112/298/240"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/256"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/0"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/112"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/147"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/172"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/197"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/1/212"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/15"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/26"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/38"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/172/304/112/298/52"), (some "316/120/223/302/112/278"), (some ⟨2021, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
