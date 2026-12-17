import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/331/405/281"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/300"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/316"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/331"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/1"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/22"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/41"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/61"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/331/405/79"), none, (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/0"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/148"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/225"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/405/241"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/258"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/281"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/300"), (some "413/153/11/401/225/353"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/11/401/225/353", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/1/405/300"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "412/153/1/405/316"), (some "413/153/11/401/225/360"), (some ⟨2023, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/11/401/225/360", ⟨2023, 1, 16, by decide +kernel⟩, ⟨["412/153/1/405/316"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "412/153/1/405/331/0"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/148"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/225"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/241"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/258"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/281"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/300"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/405/331/316"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/331/331"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/1"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/22"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/41"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/61"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/79"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/93"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/104"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/115"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/126"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/137"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/405/149"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/165"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/176"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/187"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/198"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/209"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/218"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/219"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/221"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/223"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/226"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/227"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/405/228"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/231"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/232"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/234"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/237"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/240"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/242"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/243"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/244"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/245"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/247"), (some "413/153/11/401/148/353"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/0"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/0/395/148"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/225"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/241"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/258"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/281"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/300"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/316"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/331"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/0/395/1"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/0"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/148"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/225"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/148/395/241"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/258"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/281"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/300"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/316"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/331"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/1"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/22"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/41"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/61"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/79"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/93"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/1/404/148/395/104"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/115"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/126"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/137"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/149"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/165"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/176"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/187"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/198"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/404/148/395/209"), (some "413/153/11/401/148/360"), (some ⟨2022, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/0"), (some "413/153/328/401/225/353"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/1/405/0"), (some "412/153/1/405/297"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
