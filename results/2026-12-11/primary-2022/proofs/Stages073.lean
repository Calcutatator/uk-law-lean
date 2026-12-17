import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/1/395/316"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/331"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/1"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/22"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/41"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/61"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/79"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/93"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/104"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/115"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/126"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/137"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/1/395/149"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/165"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/176"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/187"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/198"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/209"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/218"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/219"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/221"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/223"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/226"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/227"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/1/395/228"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/229"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/230"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/1/395/231"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/148"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/225"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/241"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/258"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/281"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/300"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/316"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/22/395/331"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/1"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/22"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/41"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/61"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/79"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/93"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/104"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/115"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/126"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/137"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/149"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/22/395/165"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/176"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/187"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/198"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/209"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/218"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/219"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/221"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/223"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/226"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/227"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/228"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/22/395/229"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/230"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/231"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/232"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/234"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/237"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/22/395/240"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/0"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/148"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/225"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/241"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/258"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/41/395/281"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/300"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/316"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/41/395/331"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/0"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/148"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/225"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/241"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/258"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/281"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/300"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/316"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/61/395/331"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/1"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/61/395/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/148"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/225"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/241"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/258"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/281"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/300"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/316"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/331"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/61/395/1"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
