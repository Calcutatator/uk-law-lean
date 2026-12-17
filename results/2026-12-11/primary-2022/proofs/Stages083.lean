import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/137"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/149"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/165"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/176"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/187"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/198"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/209"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/218"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/219"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/221"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/223"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/226"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/0/395/227"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/228"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/229"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/230"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/231"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/232"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/234"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/237"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/240"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/0/395/242"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/79/353"), (some "413/153/81/401/148/367"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/81/401/148/367", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/234/404/148/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/0"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/148/395/148"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/225"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/241"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/258"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/281"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/300"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/316"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/331"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/1"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/22"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/79/360"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/148/395/79/362"), (some "413/153/337/357/148/367"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/148/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/41"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/148/395/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/148/395/79"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/225/395/0"), (some "413/154/32/401/148/367"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/32/401/148/367", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/225/395/148"), (some "413/154/32/401/148/367"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/32/401/148/367", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/225/395/225"), (some "413/154/32/401/148/367"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/32/401/148/367", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/225/395/241"), (some "413/154/32/401/148/367"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/32/401/148/367", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/225/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/225/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/225/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/225/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/0"), (some "413/154/32/401/148/369/375"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/369/375", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/148/0"), (some "413/154/32/401/148/369/376"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/369/376", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/241/395/148/148"), (some "413/154/32/401/148/369/376"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/376", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/225"), (some "413/154/32/401/148/369/377"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/377", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/241/395/281/0"), (some "413/154/32/401/148/369/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/369/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/281/148"), (some "413/154/32/401/148/369/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/281/225"), (some "413/154/32/401/148/369/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/281/258"), (some "413/154/32/401/148/369/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/316"), (some "413/154/32/401/148/369/415"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/369/415", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/316", "412/153/234/404/241/395/331", "412/153/234/404/241/395/1", "412/153/234/404/241/395/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/331"), (some "413/154/32/401/148/369/415"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/369/415", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/316", "412/153/234/404/241/395/331", "412/153/234/404/241/395/1", "412/153/234/404/241/395/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/1"), (some "413/154/32/401/148/369/415"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/415", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/316", "412/153/234/404/241/395/331", "412/153/234/404/241/395/1", "412/153/234/404/241/395/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/241/395/22"), (some "413/154/32/401/148/369/415"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/369/415", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/316", "412/153/234/404/241/395/331", "412/153/234/404/241/395/1", "412/153/234/404/241/395/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/241/395/0"), (some "413/154/32/401/241/365/375"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/375", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/148/0"), (some "413/154/32/401/241/365/376"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/365/376", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/241/395/148/225"), (some "413/154/32/401/241/365/376"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/376", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/148/241"), (some "413/154/32/401/241/365/376"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/376", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/148/258"), (some "413/154/32/401/241/365/376"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/376", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/148"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/241"), (some "413/154/32/401/241/365/377"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/241/395/281/0"), (some "413/154/32/401/241/365/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/365/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/241/395/281/241"), (some "413/154/32/401/241/365/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/281"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/300"), (some "413/154/32/401/241/365/415"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/365/415", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/241/395/300"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/241/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/331"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/241/395/22"), (some "412/153/234/405/294/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/0"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/148"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/225"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/241"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/258"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/281"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
