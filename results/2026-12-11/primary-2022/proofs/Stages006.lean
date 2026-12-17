import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/258/404/395/316"), none, (some ⟨2025, 3, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/281/405/0"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/148"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/225"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/241"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/258"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/281"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/281/405/300"), (some "359/153/281/405/281"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/281/405/281", ⟨2022, 7, 27, by decide +kernel⟩, ⟨["359/153/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "359/153/300/405/0"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "359/153/300/405/148"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "359/153/300/405/225"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "359/153/300/405/241"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/300/405/258"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "359/153/300/405/281"), (some "359/153/300/405/258"), (some ⟨2022, 7, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/300/405/258", ⟨2022, 7, 29, by decide +kernel⟩, ⟨["359/153/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 7, 29, by decide +kernel⟩], 1),
  (⟨(some "359/153/316/405/0"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/148"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/225"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/241"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/258"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/281"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/300"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/316"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/331"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/1"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/22"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/41"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/61"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/79"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/93"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/104"), (some "407/153/220/401/148"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"407/153/220/401/148", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["359/153/316/405/104", "359/153/316/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "359/153/316/405/104"), (some "359/153/316/405/280/241"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/316/405/115"), (some "407/153/220/401/148"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"407/153/220/401/148", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["359/153/316/405/104", "359/153/316/405/115"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "359/153/316/405/115"), (some "359/153/316/405/280/241"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/316/405/126"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/137"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/149"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/165"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/176"), (some "359/153/316/405/280/0"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/187"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/198"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "359/153/316/405/280/148/360"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "359/153/316/405/209/281"), (some "359/153/316/405/280/148/353/375"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/209/300"), (some "359/153/316/405/280/148/353/375"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/209/281"), (some "359/153/316/405/280/148/353/376"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/209/300"), (some "359/153/316/405/280/148/353/376"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/218"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/0"), (some "359/153/316/405/280/225/360"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/225"), (some "359/153/316/405/280/225/360"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/219/258"), (some "359/153/316/405/280/225/360"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/148"), (some "359/153/316/405/280/225/353/375"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/241"), (some "359/153/316/405/280/225/353/375"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/281"), (some "359/153/316/405/280/225/353/375"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/148"), (some "359/153/316/405/280/225/353/376"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/241"), (some "359/153/316/405/280/225/353/376"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/219/281"), (some "359/153/316/405/280/225/353/376"), (some ⟨2022, 9, 24, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/221"), (some "407/154/225/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/221"), (some "359/153/316/405/280/241"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/316/405/223"), (some "407/154/225/401/148"), (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/223"), (some "359/153/316/405/280/241"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/316/405/226"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/227"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/228"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/229"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/230"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/231"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/232"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/234"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/237"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/240"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/242"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/243"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/244"), (some "359/153/316/405/280/0"), (some ⟨2022, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/245"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/247"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/249"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/251"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/254"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/255"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/256"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/259"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/260"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/264"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/266"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/267"), (some "359/153/316/405/280/0"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/316/405/268"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/270"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/276"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/278"), (some "359/153/316/405/280/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/280"), (some "359/153/316/405/280/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/405/282"), (some "359/153/316/405/280/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/0"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/148"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/225"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/241"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/258"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/316/404/395/281"), (some "359/153/316/405/280/0"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
