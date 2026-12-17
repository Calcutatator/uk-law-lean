import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/225/404/281/395/0"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/148"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/225"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/241"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/258"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/281"), (some "412/153/225/404/281/395/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/22/395/0"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/148"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/225"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/241"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/258"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/281"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/225/404/22/395/300"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/316"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/22/395/331"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/0/0"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/0/148"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/0/225"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/148"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/225"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/241"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/258"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/281"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/300"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/405/316"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/331"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/0"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/148"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/225"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/241"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/258"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/281"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/300"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/316"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/331"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/1"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/404/0/395/41"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/61"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/79"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/93"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/104"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/115"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/0/395/126"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/148/395/0"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/148/395/148"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/148/395/225"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/0"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/148"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/404/225/395/225"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/241"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/258"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/281"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/300"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/316"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/331"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/1"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/22"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/41"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/61"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/79"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/404/225/395/93"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/104"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/115"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/404/225/395/126"), (some "413/154/278/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/0/148"), (some "412/153/241/405/61/148/353"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/0/225"), (some "412/153/241/405/61/148/353"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/241/405/148"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/225"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/241"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/258"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/281"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/300"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/405/316"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/331"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/405/1"), (some "412/153/241/405/61/148/360"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/241/405/61/148/360", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/241/405/1", "412/153/241/405/22", "412/153/241/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/241/405/22"), (some "412/153/241/405/61/148/360"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/241/405/61/148/360", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/241/405/1", "412/153/241/405/22", "412/153/241/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/241/405/41"), (some "412/153/241/405/61/148/360"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/241/405/61/148/360", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/241/405/1", "412/153/241/405/22", "412/153/241/405/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/241/405/61"), (some "412/153/241/405/61/148/362"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/241/405/61/148/362", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/241/405/61"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/241/405/79"), (some "412/153/241/405/61/148/365"), (some ⟨2022, 2, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/241/405/61/148/365", ⟨2022, 2, 24, by decide +kernel⟩, ⟨["412/153/241/405/79"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/241/404/0/395/0"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/148"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/225"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/241"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/258"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/241/404/0/395/281"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/300"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/316"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/331"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/1"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/41"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/61"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/79"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/93"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/104"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/115"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/241/404/0/395/126"), (some "412/153/241/405/61/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
