import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/226/225"), (some "413/153/81/401/148/369/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/153/81/401/148/369/424"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/242"), (some "413/153/81/401/148/369/424"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/245"), (some "413/153/81/401/148/369/425"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/153/57/401/148/362/375"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "413/153/57/401/148/362/375"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/0"), (some "413/153/57/401/148/362/376/354"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/225"), (some "413/153/57/401/148/362/376/361"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/241"), (some "413/153/57/401/148/362/376/363"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/258"), (some "413/153/57/401/148/362/376/366"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/104/0"), (some "413/153/57/401/148/362/377/354"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/104/148"), (some "413/153/57/401/148/362/377/361"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/104/241"), (some "413/153/57/401/148/362/377/361"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/176"), (some "413/153/57/401/148/362/378"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/230/360"), (some "413/153/57/401/148/362/415"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/153/57/401/148/362/416"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/251"), (some "413/153/57/401/148/362/417"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/153/48/401/148/365/375"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "413/153/48/401/148/365/375"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/0"), (some "413/153/48/401/148/365/376"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/41/241"), (some "413/153/48/401/148/365/376"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/226/0"), (some "413/153/337/357/148/369/375"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/226/148"), (some "413/153/337/357/148/369/376"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/226/241"), (some "413/153/337/357/148/369/376"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/41"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/79"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/93"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/104"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/115"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/126"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/137"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/149"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/165"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/176"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/198"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/209"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/218"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/219"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/221"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/223"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/226"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/227"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/228"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/229"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/230"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/232"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/234"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/237"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/240"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/242"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/243"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/244"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/245"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/247"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/249"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/251"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/254"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/255"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/300/395/0"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/148"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/225"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/258"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/281"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/300"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/316"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/331"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/1"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/22"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/41"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/61"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/300/395/79"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/93"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/104"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/126"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/300/395/0"), (some "413/154/33/401/148/362/375"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/33/401/148/362/375", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/404/300/395/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/241"), (some "413/154/33/401/148/362/376"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/33/401/148/362/376", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/404/300/395/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/300/395/79"), (some "413/154/33/401/148/362/377"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/33/401/148/362/377", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/404/300/395/79"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/115"), (some "413/154/33/401/148/362/378"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/33/401/148/362/378", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/404/300/395/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/300/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
