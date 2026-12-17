import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/0/395/148"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/225"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/241"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/258"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/281"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/300"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/316"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/331"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/1"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/22"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/41"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/61"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/0/395/79"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/93"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/104"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/115"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/126"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/137"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/149"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/165"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/176"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/187"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/0/395/198"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/0"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/148"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/225"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/241"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/258"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/281"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/300"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/316"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/331"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/1"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/22"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/41"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/61"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/79"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/93"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/104"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/115"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/126"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/137"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/149"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/165"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/176"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/187"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/198"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/209"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/218"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/219"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/221"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/223"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/226"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/227"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/228"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/229"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/230"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/231"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/232"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/234"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/237"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/240"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/242"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/243"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/244"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/245"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/247"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/249"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/404/148/395/251"), (some "412/153/281/405/243/241"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/281/405/93"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/104"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/405/242"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/281/404/148/395/0"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/218"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/281/404/148/395/219"), none, (some ⟨2025, 11, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/0"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/0"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/148"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/148"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/225"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/225"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/241"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/241"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/258"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/405/258"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/281"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/281"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/300"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/300"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/316"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/316"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/331"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/331"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/1"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/1"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/22"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
