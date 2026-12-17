import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/405/284"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/285"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/288"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/292"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/293"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/294/0"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/295"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/0"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/0/395/331"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/0/395/1"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/0/395/22"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/93/148"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/115/0"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/115/300"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/209"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/218"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/0"), (some "413/153/81/401/148/365/375"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/148"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/225"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/241"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/258"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/281"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/300"), (some "413/153/81/401/148/365/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/316"), (some "413/153/81/401/148/365/377"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/331"), (some "413/153/81/401/148/365/378"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/0"), (some "413/153/81/401/148/365/379/354"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/148"), (some "413/153/81/401/148/365/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/225"), (some "413/153/81/401/148/365/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/241"), (some "413/153/81/401/148/365/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/258"), (some "413/153/81/401/148/365/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/281"), (some "413/153/81/401/148/365/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/300"), (some "413/153/81/401/148/365/379/363"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/331"), (some "413/153/81/401/148/365/379/366"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/1"), (some "413/153/81/401/148/365/379/366"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/1"), (some "413/153/81/401/148/365/415"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/41"), (some "413/153/81/401/148/365/416"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/61"), (some "413/153/81/401/148/365/416"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/79"), (some "413/153/81/401/148/365/416"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/93/0"), (some "413/153/81/401/148/365/417"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/93/225"), (some "413/153/81/401/148/365/417"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/93/241"), (some "413/153/81/401/148/365/417"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/104"), (some "413/153/81/401/148/365/418"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/126"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/137"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/149"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/165"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/176"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/187"), (some "413/153/81/401/148/365/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/198"), (some "413/153/81/401/148/365/424"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/209"), (some "413/153/81/401/148/365/425"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/219"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/221"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/223"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/226"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/227"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/228"), (some "413/153/81/401/148/365/426"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/229"), (some "413/153/81/401/148/365/427"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/230"), (some "413/153/81/401/148/365/429"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/231"), (some "413/153/81/401/148/365/429"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/232"), (some "413/153/81/401/148/365/429"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/234"), (some "413/153/81/401/148/365/429"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/237"), (some "413/153/81/401/148/365/430"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/240"), (some "413/153/81/401/148/365/430"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/242"), (some "413/153/81/401/148/365/430"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/0"), (some "413/153/337/401/148/365/375"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/148"), (some "413/153/337/401/148/365/376"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/225"), (some "413/153/337/401/148/365/377"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/258"), (some "413/153/337/401/148/365/378"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/0"), (some "413/153/337/401/148/365/379"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/115/316"), (some "413/153/337/401/148/365/379"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/281"), (some "413/153/337/401/148/365/415"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/1"), (some "413/153/337/401/148/365/416"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/22"), (some "413/153/337/401/148/365/417"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/93/0"), (some "413/153/337/401/148/365/418"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/93/225"), (some "413/153/337/401/148/365/418"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/198"), (some "413/153/337/401/148/365/423"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/226"), (some "413/153/337/401/148/365/424"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/228"), (some "413/153/337/401/148/365/424"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/0/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/41"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/79"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/93"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/104"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/115"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/126"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
