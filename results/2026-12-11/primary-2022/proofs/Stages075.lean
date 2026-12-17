import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/229/405/225"), (some "412/153/229/405/225/241/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/229/405/225/241/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/229/405/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/230/405/0"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/405/148"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/405/225"), (some "412/153/230/405/241/241"), none, (some [.england, .wales, .scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/230/405/241"), (some "412/153/230/405/241/148"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/230/405/241/148", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/230/405/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/230/404/395/0"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/148"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/225"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/241"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/258"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/281"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/300"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/230/404/395/316"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/331"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/1"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/22"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/41"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/61"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/79"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/93"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/104"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/115"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/126"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/230/404/395/137"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/230/404/395/149"), (some "412/153/230/405/241/225"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/137"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/149"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/165"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/176"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/187"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/198"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/209"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/218"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/219"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/221"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/223"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/226"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/228"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/229"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/0"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/148"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/225"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/241"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/258"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/281"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/300"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/316"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/331"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/225/395/1"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/22"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/41"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/225/395/61"), (some "413/154/286/401/148"), (some ⟨2023, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/258"), (some "413/153/71/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/0"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/148"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/225"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/241"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/258"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/281"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/300"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/316"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/331"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/1"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/22"), (some "412/153/231/405/260/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/405/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/41"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/61/225"), (some "412/153/231/405/260/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/405/61/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/79"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/93"), (some "412/153/231/405/260/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/93"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/104"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/115"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/126"), (some "412/153/231/405/260/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/137"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/149"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/165"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/176"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/187"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/198"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/209"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/218"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/219"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/221"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/223"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/226"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/227"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/228"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/229"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/230"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/231"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/232"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/234"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/237"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/240"), (some "412/153/231/405/260/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/242"), (some "412/153/231/405/260/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/243"), (some "412/153/231/405/260/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/244"), (some "412/153/231/405/260/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/245"), (some "412/153/231/405/260/225/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
