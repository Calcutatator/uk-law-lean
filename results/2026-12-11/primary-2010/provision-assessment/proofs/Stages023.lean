import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"363/145/84/319/138/0", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["337/141/0/350/279"], []⟩, (some [.wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/244"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/245"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/245"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/248"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/248"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/249"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/249"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/251"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/251"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/252"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/252"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/253"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/253"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/254"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/254"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/255"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/255"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/256"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/256"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/259"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/259"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/260"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/260"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/260"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/260"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/260"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/260"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/260"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/261"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "337/141/0/350/261/138"), none, (some ⟨2012, 1, 27, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/261/1"), none, (some ⟨2013, 7, 19, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/263"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/263/0"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263/204"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263/0"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263/204"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/263/138"), none, (some ⟨2013, 7, 19, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/265/0"), none, (some ⟨2012, 1, 27, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265/138"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265/138"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265/138"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265/138"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/265/138"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/266"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/266"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/267"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/267/0"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267/0"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267/0"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267/0"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267/0"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/267/138"), none, (some ⟨2012, 1, 27, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/269"), none, (some ⟨2012, 1, 27, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/269"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/269"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/270"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/270"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/271"), none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/271"), none, (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/271"), none, (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/271"), none, (some ⟨2012, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/271"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/271"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/271"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/272"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/274"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/275"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/276"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/279"), (some "363/145/84/319/138/0"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2014, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/279"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/281"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/282"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/282"), none, (some ⟨2010, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/283"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
