import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/258/395/300"), (some "413/154/32/401/225/371"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/225/371", ⟨2023, 11, 1, by decide +kernel⟩, ⟨["412/153/234/404/258"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/0"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/148"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/225"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/241"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/258"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/281"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/258/395/300"), (some "412/153/234/405/294/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/154/51/401/148/367/375"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/148"), (some "413/154/51/401/148/367/376"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/225"), (some "413/154/51/401/148/367/376"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/241"), (some "413/154/51/401/148/367/376"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/258"), (some "413/154/51/401/148/367/376"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "413/154/51/401/148/367/377"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/209"), (some "413/154/51/401/148/367/377"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/219"), (some "413/154/51/401/148/367/377"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/230/353"), (some "413/154/51/401/148/367/378"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/230/365"), (some "413/154/51/401/148/367/378"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/154/51/401/148/367/415"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/234"), (some "413/154/51/401/148/367/416"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/242"), (some "413/154/51/401/148/367/417"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/243"), (some "413/154/51/401/148/367/417"), (some ⟨2023, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/154/32/401/148/371/375"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/375", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "413/154/32/401/148/371/376"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/376", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/187"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/218/0"), (some "413/154/32/401/148/371/377"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/377", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/218/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/218/148"), (some "413/154/32/401/148/371/377"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/377", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/218/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/221/0"), (some "413/154/32/401/148/371/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/221/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/221/148"), (some "413/154/32/401/148/371/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/221/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/221/225"), (some "413/154/32/401/148/371/378"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/378", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/221/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/254"), (some "413/154/32/401/148/371/379"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/379", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/254", "412/153/234/404/281/395/255"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/255"), (some "413/154/32/401/148/371/379"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/379", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/254", "412/153/234/404/281/395/255"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/281/395/223"), (some "413/154/32/401/148/371/415"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/415", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/281/395/228"), (some "413/154/32/401/148/371/416"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/416", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/228", "412/153/234/404/281/395/229"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/229"), (some "413/154/32/401/148/371/416"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/416", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/228", "412/153/234/404/281/395/229"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/154/32/401/148/371/417"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/148/371/417", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/231"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/232"), (some "413/154/32/401/148/371/418"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/418", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/232", "412/153/234/404/281/395/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/249"), (some "413/154/32/401/148/371/418"), (some ⟨2023, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/148/371/418", ⟨2023, 10, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/232", "412/153/234/404/281/395/249"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "413/154/32/401/225/373/375"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/300"), (some "413/154/32/401/225/373/376"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/316"), (some "413/154/32/401/225/373/376"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/165"), (some "413/154/32/401/225/373/376"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "413/154/32/401/225/373/377"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/198"), (some "413/154/32/401/225/373/378"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/154/32/401/225/373/415"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/237"), (some "413/154/32/401/225/373/416"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/154/32/401/241/367/375"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/375", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "413/154/32/401/241/367/376"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/331"), (some "413/154/32/401/241/367/377"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/377", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/331"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/41/0"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/281/395/41/148"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/61/0"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/281/395/61/148"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/61/225"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/79/0"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/79/300"), (some "413/154/32/401/241/367/378"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/378", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/41", "412/153/234/404/281/395/61", "412/153/234/404/281/395/79"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/227"), (some "413/154/32/401/241/367/379"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/379", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/227", "412/153/234/404/281/395/230/362"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/230/362"), (some "413/154/32/401/241/367/379"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/154/32/401/241/367/379", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/227", "412/153/234/404/281/395/230/362"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2024, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "412/153/234/404/281/395/137"), (some "413/154/32/401/241/367/415"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/415", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/137", "412/153/234/404/281/395/149"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/149"), (some "413/154/32/401/241/367/415"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/415", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/137", "412/153/234/404/281/395/149"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "413/154/32/401/241/367/416"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/416", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/187"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/218/0"), (some "413/154/32/401/241/367/417"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/367/417", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/218"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/281/395/218/225"), (some "413/154/32/401/241/367/417"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/417", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/218"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/221/0"), (some "413/154/32/401/241/367/418"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/154/32/401/241/367/418", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/221"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/234/404/281/395/221/241"), (some "413/154/32/401/241/367/418"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/418", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/221"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/231"), (some "413/154/32/401/241/367/423"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/423", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/231"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/240"), (some "413/154/32/401/241/367/424"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/424", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/240"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/242"), (some "413/154/32/401/241/367/425"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/425", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/242"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/244"), (some "413/154/32/401/241/367/426"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/426", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/244"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/247"), (some "413/154/32/401/241/367/427"), (some ⟨2024, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/154/32/401/241/367/427", ⟨2024, 1, 31, by decide +kernel⟩, ⟨["412/153/234/404/281/395/247"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/234/404/281/395/0"), (some "413/153/81/401/148/369/375"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/281"), (some "413/153/81/401/148/369/375"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/1"), (some "413/153/81/401/148/369/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/22"), (some "413/153/81/401/148/369/376"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/61/0"), (some "413/153/81/401/148/369/377/354"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/61/241"), (some "413/153/81/401/148/369/377/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/61/258"), (some "413/153/81/401/148/369/377/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/61/281"), (some "413/153/81/401/148/369/377/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/0"), (some "413/153/81/401/148/369/378/354"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/148"), (some "413/153/81/401/148/369/378/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/225"), (some "413/153/81/401/148/369/378/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/241"), (some "413/153/81/401/148/369/378/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/258"), (some "413/153/81/401/148/369/378/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/281"), (some "413/153/81/401/148/369/378/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/300"), (some "413/153/81/401/148/369/378/363"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/234/404/281/395/79/316"), (some "413/153/81/401/148/369/378/366"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/79/331"), (some "413/153/81/401/148/369/378/366"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/218/0"), (some "413/153/81/401/148/369/379/354"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/218/241"), (some "413/153/81/401/148/369/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/218/258"), (some "413/153/81/401/148/369/379/361"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/93"), (some "413/153/81/401/148/369/415"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/104/0"), (some "413/153/81/401/148/369/416"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/104/225"), (some "413/153/81/401/148/369/416"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/115"), (some "413/153/81/401/148/369/417"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/126"), (some "413/153/81/401/148/369/417"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/187"), (some "413/153/81/401/148/369/418"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/234/404/281/395/226/0"), (some "413/153/81/401/148/369/423"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
