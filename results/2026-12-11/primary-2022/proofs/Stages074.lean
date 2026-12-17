import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/79/395/0"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/148"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/225"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/241"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/258"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/281"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/300"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/316"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/331"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/1"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/22"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/41"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/79/395/61"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/79/395/79"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/0"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/148"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/225"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/241"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/258"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/93/395/281"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/0"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/148"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/225"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/241"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/104/395/258"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/281"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/300"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/316"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/331"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/1"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/22"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/41"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/61"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/79"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/93"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/104/395/104"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/115/395/93"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/115/395/104"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/115/395/115"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/115/395/148"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/225"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/241"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/258"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/281"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/300"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/316"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/331"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/1"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/115/395/22"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/41"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/61"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/79"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/0"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/126"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/137"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/149"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/165"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/176"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/115/395/187"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/126/395/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/126/395/148"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/126/395/225"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/126/395/241"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/126/395/258"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/126/395/281"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/137/395/0"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/137/395/148"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/137/395/225"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/137/395/241"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/137/395/258"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/0"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/148"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/149/395/225"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/241"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/258"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/281"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/300"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/316"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/149/395/331"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/0"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/148"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/225"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/241"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/258"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/165/395/281"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/300"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/316"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/331"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/1"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/22"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/41"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/165/395/61"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/405/284"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/141"), (some "413/154/28/401/148"), (some ⟨2023, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/154/28/401/148", ⟨2023, 10, 28, by decide +kernel⟩, ⟨["412/153/228/405/141"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2023, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/229/405/0"), (some "412/153/229/405/225/241/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/229/405/148"), (some "412/153/229/405/225/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
