import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/300/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/41"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/79"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/93"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/104"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/300/395/115"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/300/395/126"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/61"), (some "413/154/32/401/148/373"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/373", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/316/395/61"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/316/395/0/331"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/0/1"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/0/22"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/0/41"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/148/0"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/148/148"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/148/225"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/225"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/241"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/316/395/258"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/300"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/316"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/1"), none, (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/316/395/0/0"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/148"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/225"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/241"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/258"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/281"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/300"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/316/395/0/316"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/0/331"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/0/1"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/0/22"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/0/41"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/148/0"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/148/148"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/148/225"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/148/241"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/225"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/241"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/258"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/281/225"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/300"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/316"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/331"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/1"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/22"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/41"), (some "413/154/32/401/258/360"), (some ⟨2024, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/258/360", ⟨2024, 5, 7, by decide +kernel⟩, ⟨["412/153/234/404/316"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/316/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/316/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/41"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/316/395/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/331/395/0"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/148"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/225"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/331/395/241"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/258"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/281"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/300"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/316"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/331"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/1"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/22"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/41"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/61"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/79"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/93"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/331/395/104"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/115"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/126"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/137"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/149"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/165"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/176"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/187"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/198"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/209"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/218"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/331/395/219"), (some "413/154/32/401/225/380"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/380", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
