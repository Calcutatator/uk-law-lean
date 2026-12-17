import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/61/395/104"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/115"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/126"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/137"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/149"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/165"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/176"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/61/395/187"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/0"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/148"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/225"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/241"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/79/395/258"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/281"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/79/395/300"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/0"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/148"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/225"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/241"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/258"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/281"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/300"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/316"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/93/395/331"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/93/395/1"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/0"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/148"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/225"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/241"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/258"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/281"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/300"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/316"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/104/395/331"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/115/395/0"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/148"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/115/395/225"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/241"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/258"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/281"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/300"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/316"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/331"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/1"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/22"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/41"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/61"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/79"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/115/395/93"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/104"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/115"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/115/395/126"), (some "412/153/227/405/133/225"), (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/0"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/148"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/225"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/241"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/258"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/126/395/281"), (some "412/153/227/405/133/241"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/137/395/0"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/148"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/404/137/395/225"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/241"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/258"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/281"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/300"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/316"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/331"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/1"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/22"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/404/137/395/41"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/258"), (some "413/154/291/401/148"), (some ⟨2023, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/154/291/401/148", ⟨2023, 6, 14, by decide +kernel⟩, ⟨["412/153/227/405/258"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 6, 14, by decide +kernel⟩], 1),
  (⟨(some "412/153/227/405/61"), (some "413/154/235/401/148/353"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/227"), (some "413/154/235/401/148/360"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/260"), (some "413/154/235/401/148/362"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/312"), (some "413/154/235/401/148/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/108"), (some "413/154/235/401/148/367"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/109"), (some "413/154/235/401/148/369"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/110"), (some "413/154/235/401/148/371"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/1/395/0"), (some "413/154/235/401/148/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/1/395/148"), (some "413/154/235/401/148/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/1/395/225"), (some "413/154/235/401/148/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/404/1/395/241"), (some "413/154/235/401/148/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/106/148"), (some "421/153/43/401/148"), (some ⟨2022, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/43/401/148", ⟨2022, 11, 22, by decide +kernel⟩, ⟨["412/153/227/405/106/148"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/227/405/349"), (some "413/153/3/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/3/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/227/405/349"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/351"), (some "413/153/3/401/148/360"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/3/401/148/360", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/227/405/351"], []⟩, (some [.england, .wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/227/405/2"), (some "413/153/3/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/3/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/227/405/2"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/227/405/121"), (some "413/153/3/401/225/353"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/3/401/225/353", ⟨2022, 11, 1, by decide +kernel⟩, ⟨["412/153/227/405/121"], []⟩, (some [.england, .wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/227/405/122"), (some "413/153/3/401/225/360"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/3/401/225/360", ⟨2022, 11, 1, by decide +kernel⟩, ⟨["412/153/227/405/122"], []⟩, (some [.england, .wales]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/227/405/123"), (some "413/153/3/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/3/401/148/365", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/227/405/123"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/227/405/0/0"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/0/0"), (some "413/153/262/401/148/353"), (some ⟨2022, 5, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/0/148"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/148"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/225"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/241"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/227/405/281"), none, (some ⟨2022, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
