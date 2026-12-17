import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/229"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/230"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/231"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/232"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/234"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/237"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/240"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/242"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/243"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/244"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/245"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/247"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/249"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/251"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/254"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/255"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/256"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/259"), (some "359/153/331/405/270/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/331/405/270/0", ⟨2022, 8, 11, by decide +kernel⟩, ⟨["359/153/331/405/270", "359/153/331/405/259", "359/153/331/405/260", "359/153/331/405/264", "359/153/331/405/266", "359/153/331/405/276"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 11, by decide +kernel⟩], 1),
  (⟨(some "359/153/331/405/260"), (some "359/153/331/405/270/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/331/405/270/0", ⟨2022, 8, 11, by decide +kernel⟩, ⟨["359/153/331/405/270", "359/153/331/405/259", "359/153/331/405/260", "359/153/331/405/264", "359/153/331/405/266", "359/153/331/405/276"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 11, by decide +kernel⟩], 1),
  (⟨(some "359/153/331/405/264"), (some "359/153/331/405/270/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/331/405/270/0", ⟨2022, 8, 11, by decide +kernel⟩, ⟨["359/153/331/405/270", "359/153/331/405/259", "359/153/331/405/260", "359/153/331/405/264", "359/153/331/405/266", "359/153/331/405/276"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 11, by decide +kernel⟩], 1),
  (⟨(some "359/153/331/405/266"), (some "359/153/331/405/270/0"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/331/405/270/0", ⟨2022, 8, 11, by decide +kernel⟩, ⟨["359/153/331/405/270", "359/153/331/405/259", "359/153/331/405/260", "359/153/331/405/264", "359/153/331/405/266", "359/153/331/405/276"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 11, by decide +kernel⟩], 1),
  (⟨(some "359/153/331/405/267"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/268"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/405/270"), (some "359/153/331/405/270/148"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/405/276"), (some "359/153/331/405/270/148"), (some ⟨2022, 8, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "359/153/331/404/0/395/0"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/148"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/225"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/241"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/258"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/281"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/300"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/316"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/331"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/1"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/22"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/404/0/395/41"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/61"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/79"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/93"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/104"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/115"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/126"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/137"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/149"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/165"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/176"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/187"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/404/0/395/198"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/209"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/218"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/219"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/221"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/223"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/0/395/226"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/0"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/148"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/225"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/241"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/258"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/331/404/148/395/281"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/300"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/316"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/331"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/1"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/22"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/41"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/61"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/331/404/148/395/79"), (some "359/153/331/405/270/148"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "359/153/1/405/0"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/148"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/225"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/1/405/241"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/258"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/281"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/300"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/316"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/331"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/1"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/22"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/0"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/148"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/225"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/241"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/1/404/148/395/258"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/281"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/300"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/148/395/316"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/225/395/0"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/225/395/148"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/41"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/61"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/405/79"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/0/395/0"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/0/395/148"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "359/153/1/404/0/395/225"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
