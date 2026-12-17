import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/165/405/225"), (some "389/153/165/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/165/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/165/405/241"), (some "389/153/165/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/165/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/176/405/0"), (some "389/153/176/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/176/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/176/405/148"), (some "389/153/176/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/176/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/176/405/225"), (some "389/153/176/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/176/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/176/405/241"), (some "389/153/176/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/176/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/176"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/187/405/0"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/405/148"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/405/225"), (some "389/153/187/405/225"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/405/241"), (some "389/153/187/405/225"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/404/395/0"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/404/395/148"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/187/404/395/225"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/404/395/241"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/404/395/258"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/187/404/395/281"), none, (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/198/405/0"), (some "389/153/198/405/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/198/405/148", ⟨2024, 5, 12, by decide +kernel⟩, ⟨["389/153/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "389/153/198/405/148"), (some "389/153/198/405/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/198/405/148", ⟨2024, 5, 12, by decide +kernel⟩, ⟨["389/153/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "389/153/198/405/225"), (some "389/153/198/405/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/198/405/148", ⟨2024, 5, 12, by decide +kernel⟩, ⟨["389/153/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "389/153/209/405/0"), (some "389/153/209/405/1/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/0/241"), (some "390/154/13/357/148"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/13/357/148", ⟨2023, 6, 26, by decide +kernel⟩, ⟨["389/153/209/405/0/241", "389/153/209/405/0/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 26, by decide +kernel⟩], 1),
  (⟨(some "389/153/209/405/0/331"), (some "390/154/13/357/148"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/13/357/148", ⟨2023, 6, 26, by decide +kernel⟩, ⟨["389/153/209/405/0/241", "389/153/209/405/0/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 6, 26, by decide +kernel⟩], 1),
  (⟨none, (some "389/153/209/405/1/0/353"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/209/405/1/0/353", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/209/405/148/0", "389/153/209/405/148/148", "389/153/209/405/148/300", "389/153/209/405/148/316", "389/153/209/405/148/331", "389/153/209/405/148/1", "389/153/209/405/148/22", "389/153/209/405/148/41", "389/153/209/405/148/61", "389/153/209/405/148/79", "389/153/209/405/148/93", "389/153/209/405/148/104"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "389/153/209/405/148/225"), (some "389/153/209/405/1/148/353"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/209/405/148/241"), (some "389/153/209/405/1/148/353"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/148/258"), (some "389/153/209/405/1/148/353"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/148/281"), (some "389/153/209/405/1/148/353"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/225"), (some "389/153/209/405/1/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/241"), (some "389/153/209/405/1/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/258"), (some "390/155/339/357/148/353"), (some ⟨2024, 4, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/155/339/357/148/353", ⟨2024, 4, 15, by decide +kernel⟩, ⟨["389/153/209/405/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/209/405/281"), (some "390/155/339/357/148/360"), (some ⟨2024, 4, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/155/339/357/148/360", ⟨2024, 4, 15, by decide +kernel⟩, ⟨["389/153/209/405/281"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/209/405/300"), (some "389/153/209/405/1/148"), (some ⟨2024, 5, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/209/405/316"), (some "389/153/209/405/1/0/360"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/209/405/1/0/360", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/209/405/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/209/405/331"), (some "389/153/209/405/1/0/362"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/209/405/1/0/362", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/209/405/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/209/405/1"), (some "389/153/209/405/1/0/365"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/209/405/1/0/365", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/209/405/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/209/405/22"), (some "389/153/209/405/1/0/367"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/209/405/1/0/367", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/209/405/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/218/405/0"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/148"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/225"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/241"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/258"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/281"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/300"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/316"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/218/405/331"), (some "389/153/218/405/316"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/218/405/316", ⟨2022, 5, 13, by decide +kernel⟩, ⟨["389/153/218"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/219/405/0"), (some "389/153/219/405/258/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/219/405/148"), (some "389/153/219/405/258/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/219/405/225"), (some "389/153/219/405/258/0"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/219/405/241"), (some "389/153/219/405/258/148"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/219/405/258"), (some "389/153/219/405/258/148"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/219/405/281"), (some "389/153/219/405/258/148"), (some ⟨2022, 5, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/221/405/0"), (some "389/153/221/405/148/0"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/221/405/148/0", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/221"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/221/405/148"), (some "389/153/221/405/148/0"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/221/405/148/0", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/221"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/223/405/0"), (some "389/153/223/405/148/0"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/223/405/148/0", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/223/405/148"), (some "389/153/223/405/148/0"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/223/405/148/0", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/0"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/148"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/225"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/241"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/258"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/226/405/281"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/300"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/316"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/331"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/1"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/22"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/41"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/61"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/79"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/226/405/93"), (some "389/153/226/405/79"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/226/405/79", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/226"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/0"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/148"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/225"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/241"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/258"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/281"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/300"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/316"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/331"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/1"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/22"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/41"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/61"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/79"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/227/405/93"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/104"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/115"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/126"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/137"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/149"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/165"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/176"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/187"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/198"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/209"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "389/153/227/405/218"), (some "389/153/227/405/288"), (some ⟨2022, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/227/405/288", ⟨2022, 6, 7, by decide +kernel⟩, ⟨["389/153/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 7, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
