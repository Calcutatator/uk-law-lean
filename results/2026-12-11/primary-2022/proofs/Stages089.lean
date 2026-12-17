import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/242/404/148/395/225"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/242/404/148/395/241"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/243/405/0"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/243/405/148"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/243/405/225"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/243/404/395/0"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/244/405/0"), (some "413/154/238/401/148"), (some ⟨2023, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/238/401/148", ⟨2023, 4, 3, by decide +kernel⟩, ⟨["412/153/244/405/0"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2023, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "412/153/244/405/0"), (some "412/153/244/405/148/148"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/244/405/148"), (some "412/153/244/405/148/241"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/244/405/148/241", ⟨2022, 10, 25, by decide +kernel⟩, ⟨["412/153/244/405/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "412/153/245/405/0"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/405/148"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/405/225"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/245/404/395/0"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/148"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/225"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/241"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/258"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/281"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/300"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/316"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/245/404/395/331"), none, (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/405/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/1"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/22"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/41"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/61"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/79"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/93"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/405/104"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/115"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/126"), (some "412/153/247/405/226/258"), (some ⟨2022, 12, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/247/405/226/258", ⟨2022, 12, 25, by decide +kernel⟩, ⟨["412/153/247/405/126"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 25, by decide +kernel⟩], 1),
  (⟨(some "412/153/247/405/137"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/149"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/165"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/176"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/187"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/198"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/209"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/218"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/219"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/405/221"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/223"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/405/226"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/0/395/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/404/148/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/148/395/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/404/225/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/225/395/331"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/241/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/241/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/241/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/241/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/247/404/258/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/300"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/258/395/316"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/0"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/148"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/225"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/241"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/258"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/247/404/281/395/281"), (some "412/153/247/405/226/281"), (some ⟨2022, 10, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
