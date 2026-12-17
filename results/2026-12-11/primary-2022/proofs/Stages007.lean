import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/404/395/300"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/316"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/331"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/1"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/22"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/41"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/61"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/79"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/93"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/104"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/115"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/126"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/404/395/137"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/149"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/165"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/176"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/187"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/198"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/209"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/218"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/218"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/219"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/221"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/223"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/226"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/227"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/228"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/229"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/237/0"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/258"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/41"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/126"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/176"), none, (some ⟨2023, 6, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/230"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/231"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/232"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/234"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/237/0"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/281"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/61"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/137"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/187"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/198"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/223"), none, (some ⟨2023, 6, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/0"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/148"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "359/153/331/405/165"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/237/0"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/237/148"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/237/225"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/242"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/243"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/247"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/249"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/251"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/254"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/256"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/267"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/268"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/404/0/395/331"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/209"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/221"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/226"), none, (some ⟨2022, 10, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/405/0"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/148"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/225"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/241"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/258"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/281"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/300"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/316"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/331"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/1"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/22"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/41"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/61"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/79"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/93"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/104"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/115"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/126"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/137"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/149"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/165"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/176"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/187"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/198"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/209"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/218"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/219"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/221"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/223"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/226"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/227"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/228"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
