import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/112/298/212"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/223"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/240"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/256"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/1"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/15"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/26"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/38"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/52"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/69"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/84"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/92"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/112/298/99"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/105"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/113"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/129"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/130"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/112/298/131"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/0"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/112"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/147"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/172"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/197"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/212"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/147/298/223"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/147/298/0"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/112"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/147"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/172"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/197"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/212"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/147/298/223"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/0"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/112"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/147"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/172"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/197"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/212"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/223"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/240"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/256"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/1"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/15"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/26"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/38"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/52"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/69"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/84"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/92"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/99"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/105"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/113"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/129"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/130"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/131"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/134"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/138"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/139"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/140"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/143"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/145"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/148"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/150"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/152"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/157"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/161"), (some "316/115/250/275/147"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/159"), (some "316/115/250/275/172"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "274/114/112/304/172/298/0"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/112"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/147"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/172"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/197"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/212"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/223"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/240"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/256"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/1"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/15"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/26"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/38"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/52"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/69"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/84"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/92"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "274/114/112/304/172/298/99"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/105"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/113"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/129"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/130"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/131"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/134"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/138"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/139"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/140"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/143"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "274/114/112/304/172/298/145"), (some "274/114/112/305/207/112"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
