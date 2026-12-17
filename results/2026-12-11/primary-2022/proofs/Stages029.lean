import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/148/395/225"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/241"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/258"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/281"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/300"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/316"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/331"), none, (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/331"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/1"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/22"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/41"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/61"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/148/395/79"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/93"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/104"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/115"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/126"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/137"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/149"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/165"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/0"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/148"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/225"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/241"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/148/395/258"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/281"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/300"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/316"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/1"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/22"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/41"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/61"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/79"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/93"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/104"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/115"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/148/395/126"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/137"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/149"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/165"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/0"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/148"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/225"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/241"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/258"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/281"), (some "413/153/6/401/148/362"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/362", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/225/396/0"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/225/396/148"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/225/396/225"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/225/396/241"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/225/396/258"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/225/396/281"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/0"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/148"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/225"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/241"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/258"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/281"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/300"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/316"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/241/395/331"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/1"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/22"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/41"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/61"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/79"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/93"), (some "413/153/6/401/148/365"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/0"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/148"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/225"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/241"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/258"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/241/395/281"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/300"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/316"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/331"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/1"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/22"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/41"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/61"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/79"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/241/395/93"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/405/0"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/405/148"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/316/405/225"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/405/241"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/405/258"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/405/281"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/404/0/395/0"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/404/0/395/148"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/316/404/148/395/0"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/0"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/148"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/225"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/241"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/258"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
