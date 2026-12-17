import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/251/405/310"), (some "413/154/20/401/148/362"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/20/401/148/362", ⟨2023, 2, 7, by decide +kernel⟩, ⟨["412/153/251/405/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/251/405/283"), (some "413/156/66/401/148/353"), (some ⟨2026, 4, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/156/66/401/148/353", ⟨2026, 4, 7, by decide +kernel⟩, ⟨["412/153/251/405/283"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/251/405/284"), (some "413/156/66/401/148/360"), (some ⟨2026, 4, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/156/66/401/148/360", ⟨2026, 4, 7, by decide +kernel⟩, ⟨["412/153/251/405/284"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/251/405/285"), (some "413/156/66/401/148/362"), (some ⟨2026, 4, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/156/66/401/148/362", ⟨2026, 4, 7, by decide +kernel⟩, ⟨["412/153/251/405/285"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/251/405/288"), (some "413/156/66/401/148/365"), (some ⟨2026, 4, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/156/66/401/148/365", ⟨2026, 4, 7, by decide +kernel⟩, ⟨["412/153/251/405/288"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/251/405/295"), (some "413/154/8/401/148/353"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/8/401/148/353", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/251/405/295"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/251/405/297"), (some "413/154/8/401/148/360"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/8/401/148/360", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/251/405/297"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/254/405/0"), (some "412/153/254/405/148/148"), (some ⟨2022, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/254/405/148/148", ⟨2022, 12, 7, by decide +kernel⟩, ⟨["412/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/254/405/148"), (some "412/153/254/405/148/148"), (some ⟨2022, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/254/405/148/148", ⟨2022, 12, 7, by decide +kernel⟩, ⟨["412/153/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 12, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/255/405/281"), (some "413/154/330/401/148/353"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/330/401/148/353", ⟨2023, 2, 7, by decide +kernel⟩, ⟨["412/153/255/405/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 2, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/255/405/300"), (some "413/154/330/401/148/360"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/330/401/148/360", ⟨2023, 2, 7, by decide +kernel⟩, ⟨["412/153/255/405/300"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 2, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/255/405/316"), (some "413/154/330/401/148/362"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/330/401/148/362", ⟨2023, 2, 7, by decide +kernel⟩, ⟨["412/153/255/405/316"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 2, 7, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/255/405/331"), (some "413/154/330/401/148/365"), (some ⟨2023, 2, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/330/401/148/365", ⟨2023, 2, 7, by decide +kernel⟩, ⟨["412/153/255/405/331"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 2, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/255/405/0"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/148"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/225"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/241"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/258"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/281"), (some "412/153/255/405/79/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/255/405/300"), (some "412/153/255/405/79/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/255/405/316"), (some "412/153/255/405/79/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/255/405/331"), (some "412/153/255/405/79/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/255/405/1"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/22"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/255/405/41"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/61"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/79"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/255/405/93"), (some "412/153/255/405/79/148"), (some ⟨2022, 12, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 4 := by decide +kernel
