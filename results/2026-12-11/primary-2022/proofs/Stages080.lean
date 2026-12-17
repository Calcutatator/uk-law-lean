import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/255"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/310"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/312"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/315"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/321"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/0/395/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/0/395/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/232/404/0/395/241"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/241/395/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/241/395/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/241/395/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/241/395/241"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/241"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/258"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/281"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/300"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/316"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/331"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/1"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/22"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/300/395/41"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/61"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/79"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/93"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/104"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/115"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/300/395/126"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/316"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/251/0"), (some "413/154/30/401/148/353"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/30/401/148/353", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/0", "412/153/232/405/251/148", "412/153/232/405/251/225", "412/153/232/405/251/241", "412/153/232/405/251/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/405/251/148"), (some "413/154/30/401/148/353"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/30/401/148/353", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/0", "412/153/232/405/251/148", "412/153/232/405/251/225", "412/153/232/405/251/241", "412/153/232/405/251/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/251/225"), (some "413/154/30/401/148/353"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/30/401/148/353", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/0", "412/153/232/405/251/148", "412/153/232/405/251/225", "412/153/232/405/251/241", "412/153/232/405/251/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/405/251/241"), (some "413/154/30/401/148/353"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/30/401/148/353", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/0", "412/153/232/405/251/148", "412/153/232/405/251/225", "412/153/232/405/251/241", "412/153/232/405/251/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/405/251/258"), (some "413/154/30/401/148/353"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/30/401/148/353", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/0", "412/153/232/405/251/148", "412/153/232/405/251/225", "412/153/232/405/251/241", "412/153/232/405/251/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/405/251/300"), (some "413/154/30/401/148/360"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/251/316"), (some "413/154/47/401/148"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/47/401/148", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/251/316"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 11, 20, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/264"), (some "413/154/30/401/148/362"), (some ⟨2023, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/30/401/148/362", ⟨2023, 11, 20, by decide +kernel⟩, ⟨["412/153/232/405/264"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/311"), (some "413/157/110/401/148"), (some ⟨2026, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/157/110/401/148", ⟨2026, 3, 20, by decide +kernel⟩, ⟨["412/153/232/405/311"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2026, 3, 20, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/405/0"), (some "413/154/32/401/241/353"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/353", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/0", "412/153/234/404/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/405/0"), (some "413/153/81/401/148/353"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/81/401/148/353", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/234/405/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/0"), (some "413/153/337/401/148/353"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/337/401/148/353", ⟨2022, 8, 27, by decide +kernel⟩, ⟨["412/153/234/405/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/148"), (some "413/153/81/401/148/360"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/81/401/148/360", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/234/405/148"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/405/148"), (some "413/153/337/401/148/360"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/337/401/148/360", ⟨2022, 8, 27, by decide +kernel⟩, ⟨["412/153/234/405/148"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/225"), (some "413/154/32/401/148/353"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/32/401/148/353", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/405/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/405/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/241"), (some "413/154/51/401/148/353"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/353", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/258/0"), (some "413/154/51/401/148/360"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/360", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/258/0"), (some "413/154/33/401/148/353"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/33/401/148/353", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/405/258/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/258/148"), (some "413/154/51/401/148/360"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/360", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/258/225"), (some "413/154/51/401/148/360"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/360", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/258/241"), (some "413/154/51/401/148/360"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/360", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/258"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/405/258/258"), (some "413/154/33/401/148/353"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/33/401/148/353", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/405/258/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/281"), (some "413/154/32/401/148/360"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/360", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/405/281"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/281"), (some "413/154/32/401/241/360"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/360", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/281"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/300"), (some "413/154/51/401/148/362"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/362", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/300"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/316"), (some "413/154/32/401/225/353"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/225/353", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/405/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/405/316"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/331"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/0"), (some "413/153/57/401/148/353"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/353", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/331"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/148"), (some "413/153/57/401/148/353"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/353", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/331"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/0"), (some "413/153/48/401/148/353"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/48/401/148/353", ⟨2022, 11, 24, by decide +kernel⟩, ⟨["412/153/234/405/331/0", "412/153/234/405/331/148"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/405/331/148"), (some "413/153/48/401/148/353"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/48/401/148/353", ⟨2022, 11, 24, by decide +kernel⟩, ⟨["412/153/234/405/331/0", "412/153/234/405/331/148"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/225"), (some "413/153/57/401/148/353"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/353", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/331"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/241"), (some "413/153/57/401/148/353"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/353", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/331"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/331/258"), (some "413/153/57/401/148/353"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/353", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/331"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/1"), (some "413/154/32/401/225/360"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/360", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/405/1", "412/153/234/405/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/1"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/22"), (some "413/154/32/401/225/360"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/360", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/405/1", "412/153/234/405/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/22"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/154/51/401/148/365"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/51/401/148/365", ⟨2023, 12, 12, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/154/32/401/148/362"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/362", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/154/32/401/225/362"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/362", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/154/32/401/241/362"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/362", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/405/41"), (some "413/153/81/401/148/362"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/81/401/148/362", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/153/57/401/148/360"), (some ⟨2022, 12, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/57/401/148/360", ⟨2022, 12, 29, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/153/48/401/148/360"), (some ⟨2022, 11, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/48/401/148/360", ⟨2022, 11, 24, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "413/153/337/401/148/362"), (some ⟨2022, 8, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/337/401/148/362", ⟨2022, 8, 27, by decide +kernel⟩, ⟨["412/153/234/405/41"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/41"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/61"), (some "413/153/21/401/148"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/21/401/148", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/234/405/61"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/61"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/79"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/405/79/0"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/79/0"), (some "413/154/33/401/148/360/375"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/33/401/148/360/375", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/405/79/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/405/79/148"), (some "413/154/82/401/148"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/405/79/148"), (some "413/154/33/401/148/360/376"), (some ⟨2023, 2, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/33/401/148/360/376", ⟨2023, 2, 6, by decide +kernel⟩, ⟨["412/153/234/405/79/148"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
