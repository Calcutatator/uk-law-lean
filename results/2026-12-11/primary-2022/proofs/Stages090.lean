import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/404/281/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/404/300/395/1"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/22"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/41"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/61"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/79"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/300/395/93"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/0/0"), (some "413/154/273/401/148/353"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/0/148"), (some "413/154/273/401/148/360"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/148/0"), (some "413/154/273/401/148/362"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/148/148"), (some "413/154/273/401/148/365"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/225/0"), (some "413/154/273/401/148/367"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/225/148"), (some "413/154/273/401/148/369"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/249/405/281"), (some "413/154/273/401/148/371"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/300"), (some "413/154/273/401/148/373"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/404/0"), (some "413/154/273/401/148/360"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/404/148"), (some "413/154/273/401/148/365"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/404/225"), (some "413/154/273/401/148/369"), (some ⟨2023, 5, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/0"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/148"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/225"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/241"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/258"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/281"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/300"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/249/405/316"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/331"), (some "412/153/249/405/1/0"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"412/153/249/405/1/0", ⟨2022, 12, 6, by decide +kernel⟩, ⟨["412/153/249/396/225", "412/153/249/405/331", "412/153/249/405/1", "412/153/249/405/22", "412/153/249/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/249/405/1"), (some "412/153/249/405/1/0"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"412/153/249/405/1/0", ⟨2022, 12, 6, by decide +kernel⟩, ⟨["412/153/249/396/225", "412/153/249/405/331", "412/153/249/405/1", "412/153/249/405/22", "412/153/249/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/249/405/22"), (some "412/153/249/405/1/0"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"412/153/249/405/1/0", ⟨2022, 12, 6, by decide +kernel⟩, ⟨["412/153/249/396/225", "412/153/249/405/331", "412/153/249/405/1", "412/153/249/405/22", "412/153/249/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/249/405/41"), (some "412/153/249/405/1/0"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"412/153/249/405/1/0", ⟨2022, 12, 6, by decide +kernel⟩, ⟨["412/153/249/396/225", "412/153/249/405/331", "412/153/249/405/1", "412/153/249/405/22", "412/153/249/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/249/404/0"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/404/148"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/404/225"), (some "412/153/249/405/1/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/249/405/0/0"), (some "413/157/310/401/148/353"), (some ⟨2026, 1, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/148/0"), (some "413/157/310/401/148/360"), (some ⟨2026, 1, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/225/0"), (some "413/157/310/401/148/362"), (some ⟨2026, 1, 29, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/249/405/241"), (some "413/156/170/401/148/0/353"), (some ⟨2025, 2, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/249/405/258"), (some "413/156/170/401/148/0/360"), (some ⟨2025, 2, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/0"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/148"), (some "412/153/251/405/315/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/225"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/241"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/258"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/281"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/300"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/316"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/331"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/1"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/22"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/251/405/41"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/61"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/79"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/93"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/104"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/115"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/126"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/137"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/149"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/165"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/176"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/187"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/251/405/198"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/209"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/218"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/219"), (some "412/153/251/405/315/0/353"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/251/405/315/0/353", ⟨2022, 12, 6, by decide +kernel⟩, ⟨["412/153/251/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 6, by decide +kernel⟩], 1),
  (⟨(some "412/153/251/405/221"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/223"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/226"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/227"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/228"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/229"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/230"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/231"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/251/405/232"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/234"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/237"), (some "412/153/251/405/315/0/362"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/251/405/240"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/242"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/243"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/244"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/245"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/247"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/249"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/251"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/251/405/254"), (some "412/153/251/405/315"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
