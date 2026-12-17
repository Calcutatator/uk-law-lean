import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/241/405/0"), (some "359/153/241/405/225"), (some ⟨2022, 7, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/241/405/148"), (some "359/153/241/405/225"), (some ⟨2022, 7, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/241/405/225"), (some "359/153/241/405/225"), (some ⟨2022, 7, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/241/405/241"), (some "359/153/241/405/225"), (some ⟨2022, 7, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/281"), (some "407/156/224/401/148"), (some ⟨2025, 12, 16, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/137"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/137"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/149"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/165"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/176"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/187"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/0"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/404/395/148"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/41"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/61"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/79"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/93"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/104"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/115"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/126"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/137"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/149"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/165"), none, (some ⟨2024, 2, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/225"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/404/395/241"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/258"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/281"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/300"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/316"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/331"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/1"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/22"), none, (some ⟨2025, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/225"), (some "407/154/130/401/225/353"), (some ⟨2024, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/300"), (some "407/154/130/401/225/360"), (some ⟨2024, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/316"), (some "407/154/130/401/225/362"), (some ⟨2024, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/0"), (some "407/154/130/401/148/353"), (some ⟨2023, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/405/148"), (some "407/154/130/401/148/360"), (some ⟨2023, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/241"), (some "407/154/130/401/148/362"), (some ⟨2023, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/258"), (some "407/154/130/401/148/365"), (some ⟨2023, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/331"), (some "407/154/130/401/148/367"), (some ⟨2023, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/0"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/148"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/225"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/241"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/258"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/281"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/300"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/316"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/405/331"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/1"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/22"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/41"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/61"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/79"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/93"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/104"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/115"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/126"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/137"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/149"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/405/165"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/176"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/187"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/198"), (some "359/153/258/405/221/0/353"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/258/405/221/0/353", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/258/405/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/258/405/209"), (some "359/153/258/405/221/0/360"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/258/405/221/0/360", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/258/405/209"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/258/405/218"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/219"), (some "359/153/258/405/221/0/362"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/258/405/221/0/362", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/258/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/258/405/221"), (some "359/153/258/405/221/0/365"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/258/405/221/0/365", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/258/405/221"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/258/405/223"), (some "359/153/258/405/221/0/367"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/258/405/221/0/367", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/258/405/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/258/404/395/0"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/148"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/225"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/404/395/241"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/258"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/281"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/300"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/316"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/331"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/1"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/22"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/41"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/61"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/79"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/93"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/404/395/104"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/115"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/126"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/137"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/149"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/404/395/165"), (some "359/153/258/405/221/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/258/405/137"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/165"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/405/218"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/225"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/241"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/258/404/395/258"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
