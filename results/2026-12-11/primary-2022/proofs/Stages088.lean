import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/1/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/1/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/1/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/0"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/148"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/225"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/241"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/258"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/281"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/300"), (some "413/154/32/401/225/384"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/384", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/22/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/22/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/22/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/0"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/148"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/225"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/241"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/258"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/281"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/300"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/41/395/316"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/331"), (some "413/154/32/401/225/386"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/386", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/41/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/41/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/237/405/0"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/237/405/148"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/225"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/241"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/258"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/281"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/300"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/316"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/331"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/1"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/237/405/22"), (some "412/153/237/405/22/148"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/237/405/22/148", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/240/405/0"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/148"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/240/405/225"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/241"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/258"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/281"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/300"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/405/316"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/240/404"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/0"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/148"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/225"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/241"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/258"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/242/405/281"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/300"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/316"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/331"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/1"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/22"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/41"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/61"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/79"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/93"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/104"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/115"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/242/405/126"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/405/137"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/0"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/148"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/225"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/241"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/258"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/281"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/300"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/316"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/331"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/1"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/242/404/0/395/22"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/41"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/61"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/79"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/93"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/104"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/115"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/126"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/137"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/0/395/149"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/148/395/0"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/148/395/148"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
