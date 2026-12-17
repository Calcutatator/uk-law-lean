import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/405/176"), (some "413/154/290/404/395/22"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/209"), (some "413/154/290/404/395/41"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/218"), (some "413/154/290/404/395/61"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/219"), (some "413/154/290/404/395/79"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/221"), (some "413/154/290/404/395/93"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/231/353"), (some "413/154/290/404/395/104"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/237"), (some "413/154/290/404/395/115"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/240"), (some "413/154/290/404/395/126"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/242"), (some "413/154/290/404/395/137"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/0"), (some "413/154/290/404/395/149/353"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/104"), (some "413/154/290/404/395/149/360"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/115"), (some "413/154/290/404/395/149/362"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/126"), (some "413/154/290/404/395/149/365"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/137"), (some "413/154/290/404/395/149/367"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/149"), (some "413/154/290/404/395/149/369"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/165"), (some "413/154/290/404/395/149/371"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/176"), (some "413/154/290/404/395/149/373"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/187"), (some "413/154/290/404/395/149/375"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/198"), (some "413/154/290/404/395/149/380"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/209"), (some "413/154/290/404/395/149/382"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/221"), (some "413/154/290/404/395/149/384"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/226"), (some "413/154/290/404/395/149/386"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/227"), (some "413/154/290/404/395/149/388"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/228"), (some "413/154/290/404/395/149/392"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/229"), (some "413/154/290/404/395/149/394"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/230"), (some "413/154/290/404/395/149/398"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/231"), (some "413/154/290/404/395/149/400"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/232"), (some "413/154/290/404/395/149/403"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/234"), (some "413/154/290/404/395/149/408"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/249"), (some "413/154/290/404/395/149/410"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/251"), (some "413/154/290/404/395/149/415"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/241"), (some "413/153/25/404/395/0"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/258"), (some "413/153/25/404/395/148"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/281"), (some "413/153/25/404/395/225"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/300"), (some "413/153/25/404/395/241"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/316"), (some "413/153/25/404/395/258"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/405/226"), (some "413/153/25/404/395/281"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/228"), (some "413/153/25/404/395/300"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/232"), (some "413/153/25/404/395/316"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/234/0"), (some "413/153/25/404/395/331/353"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/234/148/353"), (some "413/153/25/404/395/331/360"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/234/148/360"), (some "413/153/25/404/395/331/362"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/234/225"), (some "413/153/25/404/395/331/365"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/242"), (some "413/153/25/404/395/1"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/0"), (some "413/153/25/404/395/22/353"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/22"), (some "413/153/25/404/395/22/360"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/41"), (some "413/153/25/404/395/22/362"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/61"), (some "413/153/25/404/395/22/365"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/79"), (some "413/153/25/404/395/22/367"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/93"), (some "413/153/25/404/395/22/369"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/237"), (some "413/153/25/404/395/22/371"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/240"), (some "413/153/25/404/395/22/373"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/242"), (some "413/153/25/404/395/22/375"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/243"), (some "413/153/25/404/395/22/380"), (some ⟨2022, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/0"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/148"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/225"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/241"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/258"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/281"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/405/300"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/316"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/331"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/1"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/22"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/41"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/61"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/79"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/93"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/104"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/115"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/126"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/405/137"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/149"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/165"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/176"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/187"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/198"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/209"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/218"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/219"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/221"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/223"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/226"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/405/227"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/228"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/229"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/230"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/231"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/232"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/234"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/237"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/240"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/242"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/243"), (some "412/153/281/405/243/225"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/281/405/243/225", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/281/405/243"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/281/404/0/395/0"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
