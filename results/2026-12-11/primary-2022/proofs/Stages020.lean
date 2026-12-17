import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/405/41"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/41"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/61"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/61"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/61"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/79"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/79"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/79"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/93"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/93"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/93"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/104"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/405/104"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/104"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/115"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/115"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/115"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/126"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/126"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/126"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/137"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/137"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/405/137"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/405/149"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/405/165"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/405/176"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/405/187"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/405/198"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/405/209"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/405/218"), (some "412/153/0/405/209/0/360"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/0/405/209/0/360", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/0/405/149", "412/153/0/405/165", "412/153/0/405/176", "412/153/0/405/187", "412/153/0/405/198", "412/153/0/405/209", "412/153/0/405/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/0/404/395/0"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/148"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/225"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/241"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/258"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/281"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/404/395/300"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/316"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/331"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/1"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/22"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/41"), (some "413/153/299/401/225"), (some ⟨2022, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/0"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/148"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/225"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/241"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/258"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/281"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/404/395/300"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/316"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/331"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/1"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/22"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/41"), (some "413/153/299/401/241"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/0/404/395/0"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/148"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/225"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/241"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/258"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/281"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/0/404/395/300"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/316"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/331"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/1"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/22"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/0/404/395/41"), (some "412/153/0/405/209/148"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/148/405/0"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/148"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/225"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/241"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/258"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/281"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/148/405/300"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/316"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/331"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/148/405/1"), (some "412/153/148/405/331"), (some ⟨2022, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/148/405/331", ⟨2022, 2, 8, by decide +kernel⟩, ⟨["412/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/225/405/302/0"), (some "413/154/297/401/148"), (some ⟨2023, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/405/302/148"), (some "413/154/297/401/148"), (some ⟨2023, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/405/302/225"), (some "413/154/297/401/148"), (some ⟨2023, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/225/395/258"), none, (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/258/395/148"), (some "413/153/35/401/148/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/258/395/225"), (some "413/153/35/401/148/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/258/395/241"), (some "413/153/35/401/148/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/258/395/258"), (some "413/153/35/401/148/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/225/404/258/395/281"), (some "413/153/35/401/148/0"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/258/395/148"), (some "412/153/225/404/258/395/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/258/395/225"), (some "412/153/225/404/258/395/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/258/395/241"), (some "412/153/225/404/258/395/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/258/395/258"), (some "412/153/225/404/258/395/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/258/395/281"), (some "412/153/225/404/258/395/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/225/404/281/395/0"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/281/395/148"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/281/395/225"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/281/395/241"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/281/395/258"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/225/404/281/395/281"), (some "413/153/275/401/148"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
