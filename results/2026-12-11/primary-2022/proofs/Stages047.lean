import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/312"), (some "421/153/59/401/148/362/376"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/314"), (some "421/153/59/401/148/362/377"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/59/401/148/362/377", ⟨2022, 12, 9, by decide +kernel⟩, ⟨["412/153/226/404/258/395/314"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/320/0"), (some "421/153/59/401/148/362/378"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/320/148"), (some "421/153/59/401/148/362/378"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/241/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/241/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/281"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/331"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/1"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/22/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/22/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/22/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/258"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/281"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/79/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "412/153/226/404/258/395/93/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/104"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/316"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/251/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/251/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/259"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/260"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/266"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/268/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/276/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/276/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/294"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/302"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/308/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/308/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/310"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/311/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/311/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/312"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "412/153/226/404/258/395/314"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/320/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/320/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/321"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/323/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/323/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/323/300"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/323/331"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/323/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/324/0"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/324/225"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/0"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/148"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/225"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/241"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/281/395/258"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/281"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/300"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/316"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/331"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/1"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/22"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/41"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/61"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/79"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/93"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/104"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/281/395/115"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/126"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/137"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/149"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/165"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/176"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/187"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/198"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/209"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/218"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/219"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/221"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/281/395/223"), (some "413/154/352/401/148/392/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/226"), (some "413/154/352/401/148/392/376"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/226"), (some "421/154/336/401/148/360/429"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/281/395/226"), (some "413/154/233/401/225/0/423"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/423", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/270"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/241/258"), (some "413/154/352/401/148/353"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/258"), (some "413/154/233/401/148/0/353"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/148/0/353", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["412/153/226/405/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/281"), (some "413/154/233/401/148/0/360"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/148/0/360", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["412/153/226/405/281"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/316"), (some "413/154/233/401/148/0/362"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/148/0/362", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["412/153/226/405/316"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/331/0"), (some "413/153/45/401/148/360"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/153/45/401/148/360", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/331/0", "412/153/226/405/331/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/331/148"), (some "413/153/45/401/148/360"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/153/45/401/148/360", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/331/0", "412/153/226/405/331/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/331/225"), (some "413/154/233/401/148/0/365"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/148/0/365", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["412/153/226/405/331/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/1"), (some "413/154/352/401/148/360"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/360", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/1"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
