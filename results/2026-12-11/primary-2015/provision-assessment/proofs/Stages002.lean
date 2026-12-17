import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/304/298/138"), (some "316/114/42/275/197/303/313"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/139"), (some "316/114/42/275/197/303/313"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/150"), (some "316/114/42/275/197/308"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/112/172"), (some "316/114/42/275/112/273"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/147/172"), (some "316/114/42/275/112/277"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/147/172"), (some "316/114/42/275/197/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/0"), (some "316/114/42/275/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/112"), (some "316/114/42/275/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/197"), (some "316/114/42/275/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/147"), (some "316/114/42/275/112/278"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/172"), (some "316/114/42/275/112/278"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/112/279"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "316/114/42/275/112/280"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/305/212/223"), (some "316/114/42/275/147/273"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/223/147"), (some "316/114/42/275/112/281"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/223/197"), (some "316/114/42/275/147/277"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/240"), (some "316/114/42/275/112/282"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/256"), (some "316/114/42/275/112/283"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/15/197"), (some "316/114/42/275/112/284"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/92/172/273"), (some "316/114/42/275/112/289"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/0"), (some "316/114/42/275/147/278"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/112"), (some "316/114/42/275/147/279"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/147"), (some "316/114/42/275/147/279"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/223"), (some "316/114/42/275/147/279"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/140/240"), (some "316/114/42/275/147/279"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/166/223"), (some "316/114/42/275/112/290"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/168/112"), (some "316/114/42/275/112/291"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/171/172"), (some "316/114/42/275/112/292"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/173/112"), (some "316/114/42/275/112/293"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/180/112/279"), (some "316/114/42/275/112/296"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/183/278"), (some "316/114/42/275/112/297"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/147"), (some "316/114/42/275/112/300"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/172"), (some "316/114/42/275/112/300"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/192"), (some "316/114/42/275/147/280"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/193"), (some "316/114/42/275/147/280"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/195"), (some "316/114/42/275/147/281"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/201/0"), (some "316/114/42/275/147/282"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/201/172"), (some "316/114/42/275/112/301"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/201/197"), (some "316/114/42/275/147/283"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/204/147"), (some "316/114/42/275/147/284"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/204/172"), (some "316/114/42/275/147/284"), (some ⟨2015, 5, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/209/112"), (some "316/114/42/275/112/303"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/209/112"), (some "316/114/42/275/172/273"), (some ⟨2015, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/143/282"), (some "316/114/42/275/112/307/284"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/148"), (some "316/114/42/275/112/307/285"), (some ⟨2015, 5, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/140"), (some "316/114/42/275/172/277/284"), (some ⟨2015, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/172/277/285"), (some ⟨2015, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/304/298/145"), (some "316/114/42/275/172/277/286"), (some ⟨2015, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/112"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/147"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/172"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/223"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/223"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/240"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/240"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/256"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/256"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/1"), (some "316/114/98/275/112/278"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/278", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/1"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/15"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/15"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/26"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/26"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/38"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/38"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/52"), (some "316/114/98/275/112/279"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/279", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/52"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/52"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/69"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/69"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/84"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/84"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/92"), (some "316/114/98/275/112/280"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/280", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/92"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/92"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/99"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/99"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/105"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/105"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/113"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/113"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/129"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/129"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/130"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/130/0"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/130/172"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/305/130/112"), (some "316/114/98/275/112/281"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/281", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/130/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/130/147"), (some "316/114/98/275/112/282"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/282", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/130/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/131"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/131"), (some "274/114/112/305/207/0/277"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/134"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/134"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/138"), (some "316/115/250/275/112"), (some ⟨2016, 2, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/305/138"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/139"), (some "316/114/98/275/112/283"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/283", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/139"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/305/140"), (some "316/114/98/275/112/284"), (some ⟨2015, 10, 16, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"316/114/98/275/112/284", ⟨2015, 10, 16, by decide +kernel⟩, ⟨["274/114/112/305/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 10, 16, by decide +kernel⟩], 1),
  (⟨(some "274/114/112/305/140"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
