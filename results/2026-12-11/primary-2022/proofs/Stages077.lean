import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/148/395/126"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/137"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/149"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/165"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/225"), (some "413/154/40/401/148/353"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/353", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/405/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/405/227"), (some "413/157/303/401/148"), (some ⟨2026, 9, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/230/0"), (some "413/155/274/401/148/353"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/230/148"), (some "413/155/274/401/148/353"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/230/241"), (some "413/155/274/401/148/353"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/230/258"), (some "413/155/274/401/148/353"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/231"), (some "413/154/40/401/148/360"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/360", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/405/231"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/405/232"), (some "413/154/40/401/148/362"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/154/40/401/148/362", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/405/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 7, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/237"), (some "413/154/40/401/148/365"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/40/401/148/365", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 7, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/247"), (some "413/155/263/401/148"), (some ⟨2024, 4, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/155/263/401/148", ⟨2024, 4, 16, by decide +kernel⟩, ⟨["412/153/231/405/247"], []⟩, (some [.england, .wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/0"), (some "413/154/40/401/148/367"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/367", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/404/148/395/0", "412/153/231/404/148/395/148", "412/153/231/404/148/395/225", "412/153/231/404/148/395/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/148"), (some "413/154/40/401/148/367"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/367", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/404/148/395/0", "412/153/231/404/148/395/148", "412/153/231/404/148/395/225", "412/153/231/404/148/395/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/225"), (some "413/154/40/401/148/367"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/367", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/404/148/395/0", "412/153/231/404/148/395/148", "412/153/231/404/148/395/225", "412/153/231/404/148/395/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/241"), (some "413/154/40/401/148/367"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/40/401/148/367", ⟨2023, 11, 7, by decide +kernel⟩, ⟨["412/153/231/404/148/395/0", "412/153/231/404/148/395/148", "412/153/231/404/148/395/225", "412/153/231/404/148/395/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/241/395/148"), (some "413/157/303/401/148"), (some ⟨2026, 9, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/0"), (some "413/155/274/401/148/360/375"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/241"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/258"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/281"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/300"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/258/395/316"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/331"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/1"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/22"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/41"), (some "413/155/274/401/148/360/376"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/79"), (some "413/155/274/401/148/360/377"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/93"), (some "413/155/274/401/148/360/377"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/104"), (some "413/155/274/401/148/360/377"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/115"), (some "413/155/274/401/148/360/377"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/187"), (some "413/155/274/401/148/360/378"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/198"), (some "413/155/274/401/148/360/415"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/218"), (some "413/155/274/401/148/360/416"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/258/395/219"), (some "413/155/274/401/148/360/417"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/221"), (some "413/155/274/401/148/360/418"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/148"), (some "413/154/40/401/148/369"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/225"), (some "413/154/40/401/148/369"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/126"), (some "413/154/40/401/148/369"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/209"), (some "413/154/40/401/148/369"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/258/395/223"), (some "413/154/40/401/148/369"), (some ⟨2023, 11, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/1/148"), (some "413/154/250/401/148/353"), (some ⟨2023, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/250/401/148/353", ⟨2023, 5, 10, by decide +kernel⟩, ⟨["412/153/232/405/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/1/225"), (some "413/154/250/401/148/353"), (some ⟨2023, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/250/401/148/353", ⟨2023, 5, 10, by decide +kernel⟩, ⟨["412/153/232/405/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/1/241"), (some "413/154/250/401/148/353"), (some ⟨2023, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/250/401/148/353", ⟨2023, 5, 10, by decide +kernel⟩, ⟨["412/153/232/405/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/1/258"), (some "413/154/250/401/148/353"), (some ⟨2023, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/250/401/148/353", ⟨2023, 5, 10, by decide +kernel⟩, ⟨["412/153/232/405/1"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/148"), (some "413/154/250/401/148/360"), (some ⟨2023, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/250/401/148/360", ⟨2023, 5, 10, by decide +kernel⟩, ⟨["412/153/232/404/148"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 5, 10, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/405/245"), (some "413/154/222/401/225/353"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/222/401/225/353", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/405/245"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/256/258"), (some "413/154/222/401/148/353"), (some ⟨2023, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/148/353", ⟨2023, 3, 31, by decide +kernel⟩, ⟨["412/153/232/405/256/258"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/259"), (some "413/154/222/401/148/360"), (some ⟨2023, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/222/401/148/360", ⟨2023, 3, 31, by decide +kernel⟩, ⟨["412/153/232/405/259"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/405/260"), (some "413/154/222/401/148/362"), (some ⟨2023, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/222/401/148/362", ⟨2023, 3, 31, by decide +kernel⟩, ⟨["412/153/232/405/260"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/232/404/281/395/0"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/148"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/225"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/241/353"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/258"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/281"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/300"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/316"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/281/395/331"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/1"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/404/281/395/22"), (some "413/154/222/401/225/360"), (some ⟨2023, 4, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/222/401/225/360", ⟨2023, 4, 12, by decide +kernel⟩, ⟨["412/153/232/404/281"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/244"), (some "413/154/229/401/148/0/353"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/282"), (some "413/154/229/401/225/353"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/283"), (some "413/154/229/401/225/360"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/284"), (some "413/154/229/401/225/362"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/285"), (some "413/154/229/401/225/365"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/288"), (some "413/154/229/401/225/367"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/292"), (some "413/154/229/401/225/369"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/295"), (some "413/154/229/401/225/371"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/297"), (some "413/154/229/401/225/373"), (some ⟨2023, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/258/395/148"), (some "413/154/229/401/148/0/360"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/225"), (some "413/154/229/401/148/0/360"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/41"), (some "413/154/229/401/148/0/360"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/0"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/241"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/258"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/281"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/300/0"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/300/148"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/300/258"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/232/404/258/395/331"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/232/404/258/395/1"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/404/258/395/22"), none, (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/232/405/225"), (some "413/153/14/401/148/353"), (some ⟨2022, 11, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/14/401/148/353", ⟨2022, 11, 23, by decide +kernel⟩, ⟨["412/153/232/405/225"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 11, 23, by decide +kernel⟩], 1),
  (⟨(some "412/153/232/405/241/148"), (some "413/153/14/401/148/360"), (some ⟨2022, 11, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/14/401/148/360", ⟨2022, 11, 23, by decide +kernel⟩, ⟨["412/153/232/405/241"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/232/405/0"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/148"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/225"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/241"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/258"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/281"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/300"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/232/405/316"), (some "412/153/232/405/327/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
