import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/225/395/0"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/148"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/225"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/241"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/258"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/281"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/300"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/225/395/0"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/225/395/148"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/225/395/225"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/225/395/241"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/225/395/258"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/225/395/281"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/225/395/300"), (some "412/153/1/405/297"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/0"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/148"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/225"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/241"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/258"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/281"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/300"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/316"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/331"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/1"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/241/395/22"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/41"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/61"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/79"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/241/395/0"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/148"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/225"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/241"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/258"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/281"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/300"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/316"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/241/395/331"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/1"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/22"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/41"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/61"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/241/395/79"), (some "412/153/1/405/297"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/258/395/0"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/258/395/148"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/258/395/225"), (some "413/153/328/401/241/362"), (some ⟨2022, 9, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/258/395/0"), (some "412/153/1/405/297"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/258/395/148"), (some "412/153/1/405/297"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/1/404/258/395/225"), (some "412/153/1/405/297"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/22/405/0"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/405/148"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/405/225"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/405/241"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/405/258"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/405/281"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/0"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/148"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/225"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/241"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/258"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/281"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/22/404/395/300"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/316"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/331"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/1"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/22"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/41"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/61"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/79"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/93"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/104"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/115"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/126"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/22/404/395/137"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/149"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/165"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/176"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/187"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/198"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/209"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/218"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/219"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/221"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/223"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/226"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/22/404/395/227"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/228"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/229"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/230"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/22/404/395/231"), (some "412/153/22/405/281/225"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/22/405/281/225", ⟨2022, 3, 24, by decide +kernel⟩, ⟨["412/153/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 24, by decide +kernel⟩], 1),
  (⟨(some "412/153/41/405/0"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/148"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/225"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/241"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/258"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/281"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/41/405/300"), (some "412/153/41/405/227/241"), (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
