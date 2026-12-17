import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/150"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/152"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/157"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/159"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/161"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/163"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/198"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/204/112"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/209/0"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/0"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/147"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/172"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/304/298/197"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/212"), (some "316/116/133/275/112"), (some ⟨2017, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/0"), (some "316/115/16/275/172/273"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/197"), (some "316/115/16/275/172/277"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/212"), (some "316/115/16/275/172/277"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/148"), (some "316/115/16/275/172/278"), (some ⟨2016, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/168/0"), (some "316/115/16/275/147/273"), (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/168/147"), (some "316/115/16/275/112/273"), (some ⟨2016, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/173/0"), (some "316/115/16/275/147/277"), (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/173/112"), (some "316/115/16/275/147/277"), (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/201/0"), (some "316/115/16/275/112/277"), (some ⟨2016, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/112/0"), (some "316/114/42/275/212/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/112/112"), (some "316/114/42/275/212/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/112/147"), (some "316/114/42/275/212/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/112/172"), (some "316/114/42/275/212/273"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/147/0"), (some "316/114/42/275/197/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/147/112"), (some "316/114/42/275/197/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/147/147"), (some "316/114/42/275/197/273"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/147"), (some "316/114/42/275/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/172/172"), (some "316/114/42/275/212/277"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/212/278"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "316/114/42/275/212/278"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "316/114/42/275/212/279"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/305/212/112"), (some "316/114/42/275/212/279"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/212/223"), (some "316/114/42/275/212/279"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/212/280"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/305/223/147"), (some "316/114/42/275/212/280"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/1"), (some "316/114/42/275/197/277"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/197/278"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/305/15/197"), (some "316/114/42/275/197/278"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/26"), (some "316/114/42/275/197/279"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/52"), (some "316/114/42/275/197/280"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/69/0/273"), (some "316/114/42/275/197/281"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/92"), (some "316/114/42/275/197/282"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/99"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/105"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/113"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/129"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/130"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/131"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/134"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/138"), (some "316/114/42/275/197/283"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/140/256"), (some "316/114/42/275/197/284"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/143"), (some "316/114/42/275/197/284"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/145"), (some "316/114/42/275/197/284"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/176/0/273"), (some "316/114/42/275/212/281"), (some ⟨2016, 1, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/197/289"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 2)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/180/112/279"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/183/278"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/0"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/112"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/147"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/185/172"), (some "316/114/42/275/197/290"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/187"), (some "316/114/42/275/197/291"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/191"), (some "316/114/42/275/197/291"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "316/114/42/275/197/292"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "274/114/0/305/201/0"), (some "316/114/42/275/197/293"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/201/112"), (some "316/114/42/275/197/296"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/201/147"), (some "316/114/42/275/197/296"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/305/202"), (some "316/114/42/275/197/297"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/204/0"), (some "316/114/42/275/197/300"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/209/0"), (some "316/114/42/275/197/301"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/305/209/112"), (some "316/114/42/275/197/307"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/0"), (some "316/114/42/275/197/303/284"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/112"), (some "316/114/42/275/197/303/285"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/223"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/240"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/256"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/1"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/15"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/26"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/0/304/298/38"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/52"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/69"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/84"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/92"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/99"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/105"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/113"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/129"), (some "316/114/42/275/197/303/286"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/130"), (some "316/114/42/275/197/303/287"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/131"), (some "316/114/42/275/197/303/312"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/0/304/298/134"), (some "316/114/42/275/197/303/313"), (some ⟨2015, 9, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
