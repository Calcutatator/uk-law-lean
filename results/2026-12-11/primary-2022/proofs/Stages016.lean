import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/288"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/292"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/293"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/294"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/295"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/297"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/301"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/302"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/304"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/306"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/308"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/310"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/225/395/311"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/312"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/314"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/315"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/317"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/320"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/321"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/225/395/324"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/0"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/148"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/225"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/241"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/404/241/395/258"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/281"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/300"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/316"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/241/395/331"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/404/258"), (some "389/153/126/405/105/0"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/126/405/75"), (some "390/154/41/357/148"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/34"), (some "390/155/226/357/148/0/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/37"), (some "390/155/226/357/148/0/360"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/42"), (some "390/155/226/357/148/0/362"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/67"), (some "390/155/133/357/148/353"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/405/85"), (some "390/155/226/357/148/0/365"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/126/405/102"), (some "390/155/226/357/148/0/367"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/404/225/395/249"), (some "390/155/133/357/148/360/375"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/404/225/395/267"), (some "390/155/133/357/148/360/376"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/126/404/225/395/268"), (some "390/155/133/357/148/360/377"), (some ⟨2024, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/221"), (some "390/154/327/357/148/353"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/404/241/395/0/360"), (some "390/154/327/357/148/360"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/404/241/395/148"), (some "390/154/327/357/148/360"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/404/241/395/225/360"), (some "390/154/327/357/148/360"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/404/241/395/241"), (some "390/154/327/357/148/360"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/404/241/395/258"), (some "390/154/327/357/148/360"), (some ⟨2023, 6, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/0"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/0"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/405/148"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/148"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/225"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/225"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/241"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/241"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/258"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/258"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/281"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/281"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/300"), (some "390/154/135/357/225/353"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/300"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/405/316"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/316"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/331"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/331"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/1"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/1"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/22"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/22"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/41"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/41"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/61"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/61"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/405/79"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/79"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/93"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/93"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/104"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/104"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/115"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/115"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/126"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/126"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/137"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/137"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/405/149"), (some "390/154/84/357/225"), (some ⟨2023, 9, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/137/405/149"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/165"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/176"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/187"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/198"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/209"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/218"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/219"), (some "389/153/137/405/226/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/405/165", "389/153/137/405/176", "389/153/137/405/187", "389/153/137/405/198", "389/153/137/405/209", "389/153/137/405/218", "389/153/137/405/219"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/221"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/405/223"), (some "389/153/137/405/226/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/396/241", "389/153/137/405/223", "389/153/137/405/226", "389/153/137/405/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/405/226"), (some "389/153/137/405/226/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/396/241", "389/153/137/405/223", "389/153/137/405/226", "389/153/137/405/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
