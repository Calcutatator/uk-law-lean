import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/404/0/395/258/22"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/300/225"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/300/241"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/300/258"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/300/281"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/300/300"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "358/153/0/404/0/395/1/148"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/1/258"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/1/281"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/22/0"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/61"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/404/0/395/79"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/93/0/353"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/126"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/137"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/149"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/165"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/176"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/331/258"), (some "421/154/338/357/225/387"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/154/338/357/241/365/375"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/404/0/395/281"), (some "421/154/338/357/241/365/376"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/316/241"), (some "421/154/338/357/241/365/377"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/316/258"), (some "421/154/338/357/241/365/377"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/404/0/395/316/331"), (some "421/154/338/357/241/365/377"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/331/241/360"), (some "421/154/338/357/241/365/378"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/331/258"), (some "421/154/338/357/241/365/378"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/22/258"), (some "421/154/338/357/241/365/415"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/0"), (some "421/153/64/357/148/362/375"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/375", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/0", "358/153/0/404/0/395/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/148"), (some "421/153/64/357/148/362/375"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/375", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/0", "358/153/0/404/0/395/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/225"), (some "421/153/64/357/148/362/376"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/376", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/241/0/353"), (some "421/153/64/357/148/362/377"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/377", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/241/0/353", "358/153/0/404/0/395/241/0/362"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/241/0/362"), (some "421/153/64/357/148/362/377"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/377", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/241/0/353", "358/153/0/404/0/395/241/0/362"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/258/0"), (some "421/153/64/357/148/362/378"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/378", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/258/0", "358/153/0/404/0/395/258/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/258/148"), (some "421/153/64/357/148/362/378"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/378", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/258/0", "358/153/0/404/0/395/258/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/300/0"), (some "421/153/64/357/148/362/415"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/415", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/300/0", "358/153/0/404/0/395/300/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/404/0/395/300/148"), (some "421/153/64/357/148/362/415"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/415", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/300/0", "358/153/0/404/0/395/300/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/1/0"), (some "421/153/64/357/148/362/416"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/416", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/1/0", "358/153/0/404/0/395/1/225", "358/153/0/404/0/395/1/241", "358/153/0/404/0/395/1/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/1/225"), (some "421/153/64/357/148/362/416"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/416", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/1/0", "358/153/0/404/0/395/1/225", "358/153/0/404/0/395/1/241", "358/153/0/404/0/395/1/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/1/241"), (some "421/153/64/357/148/362/416"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/416", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/1/0", "358/153/0/404/0/395/1/225", "358/153/0/404/0/395/1/241", "358/153/0/404/0/395/1/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/1/300"), (some "421/153/64/357/148/362/416"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/416", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/1/0", "358/153/0/404/0/395/1/225", "358/153/0/404/0/395/1/241", "358/153/0/404/0/395/1/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/0/395/22/0"), (some "421/153/64/357/148/362/417"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/64/357/148/362/417", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/22/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/404/0/395/22/148"), (some "421/153/64/357/148/362/417"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/417", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/22/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/404/0/395/41"), (some "421/153/64/357/148/362/418"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/362/418", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/404/0/395/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/404/148/395/0"), (some "421/154/338/357/148/420"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/148/395/148"), (some "421/154/338/357/148/420"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/148/395/225"), (some "421/154/338/357/148/420"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/148/395/241"), (some "421/154/338/357/148/420"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/404/241/395/149/0"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/241/395/149/148/353"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/241/395/221/353"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/241/395/221/360"), (some "421/154/338/357/241/367/375"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/241/395/242"), (some "421/154/338/357/241/367/376"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/153/64/357/148/360"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/360", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/405/331/148", "358/153/0/405/331/225", "358/153/0/405/331/241", "358/153/0/405/331/258", "358/153/0/405/331/300", "358/153/0/405/331/316"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/0"), (some "421/153/64/357/148/353"), (some ⟨2022, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/153/64/357/148/353", ⟨2022, 12, 15, by decide +kernel⟩, ⟨["358/153/0/405/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/281/0/353"), (some "421/155/318/357/148/353"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/353", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/281/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/281/0/360"), (some "421/155/318/357/148/353"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/353", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/281/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/281/0/362"), (some "421/155/318/357/148/353"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/353", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/281/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/281/0/365"), (some "421/155/318/357/148/353"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/353", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/281/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/281/148"), (some "421/155/318/357/241/0"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/187"), (some "421/155/318/357/148/360"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/360", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/187"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/209/0"), (some "421/156/246/357/1"), (some ⟨2026, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/209/241"), (some "421/156/246/357/1"), (some ⟨2026, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/156/246/357/148/353"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/353", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/209/148", "358/153/0/405/209/225", "358/153/0/405/209/258", "358/153/0/405/209/281", "358/153/0/405/209/316", "358/153/0/405/209/331", "358/153/0/405/209/1", "358/153/0/405/209/22"], []⟩, none, .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/218"), (some "421/156/246/357/331"), (some ⟨2026, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/219"), (some "421/156/246/357/148/360"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/360", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/219"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/221"), (some "421/156/246/357/148/362"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/362", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/221"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/223"), (some "421/156/246/357/148/365"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/365", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/226/148"), (some "421/156/246/357/148/367"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/367", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/226"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/227"), (some "421/156/246/357/148/369"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/369", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/227"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/228"), (some "421/156/246/357/148/371"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/371", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/228"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/229"), (some "421/157/284/357/198"), (some ⟨2027, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/157/284/357/198", ⟨2027, 1, 1, by decide +kernel⟩, ⟨["358/153/0/405/229"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/229"), (some "421/156/246/357/225/353"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/231"), (some "421/156/246/357/148/373"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/373", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/231"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/232"), (some "421/156/246/357/148/375"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/375", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/232"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/234"), (some "421/156/246/357/148/380"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/380", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/237"), (some "421/156/246/357/148/382"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/382", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/240"), (some "421/156/246/357/148/384"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/384", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/242"), (some "421/156/246/357/148/386"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/386", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/243"), (some "421/156/246/357/148/388"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/388", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/243"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/244"), (some "421/156/246/357/148/392"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/392", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/244"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/245"), (some "421/156/246/357/148/394"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/394", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/247"), (some "421/156/246/357/148/398"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/398", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/247"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/249"), (some "421/156/246/357/148/400"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/400", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/254"), (some "421/156/246/357/148/403"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"421/156/246/357/148/403", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/254"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/255"), (some "421/156/246/357/148/408"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/156/246/357/148/408", ⟨2025, 4, 5, by decide +kernel⟩, ⟨["358/153/0/405/255"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "358/153/0/405/256"), (some "421/157/284/357/104/353"), (some ⟨2026, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/157/284/357/104/353", ⟨2026, 7, 31, by decide +kernel⟩, ⟨["358/153/0/405/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 7, 31, by decide +kernel⟩], 1),
  (⟨none, (some "421/155/318/357/148/362"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/318/357/148/362", ⟨2024, 8, 1, by decide +kernel⟩, ⟨["358/153/0/405/259/0", "358/153/0/405/259/148", "358/153/0/405/259/225", "358/153/0/405/259/241/360", "358/153/0/405/259/241/362", "358/153/0/405/259/300", "358/153/0/405/259/316"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/259/241/353"), (some "421/155/318/357/258/0"), (some ⟨2024, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/259/258"), (some "421/157/284/357/148/353"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/157/284/357/148/353", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["358/153/0/405/259"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/259/281"), (some "421/157/284/357/148/353"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"421/157/284/357/148/353", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["358/153/0/405/259"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "358/153/0/405/260"), (some "421/157/284/357/241/0"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/157/284/357/241/0", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["358/153/0/405/260", "358/153/0/405/264", "358/153/0/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/260"), (some "421/156/246/357/316/0"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/264"), (some "421/157/284/357/241/0"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/157/284/357/241/0", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["358/153/0/405/260", "358/153/0/405/264", "358/153/0/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "358/153/0/405/264"), (some "421/156/246/357/316/0"), (some ⟨2025, 4, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/266"), (some "421/157/284/357/241/0"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/157/284/357/241/0", ⟨2026, 4, 1, by decide +kernel⟩, ⟨["358/153/0/405/260", "358/153/0/405/264", "358/153/0/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
