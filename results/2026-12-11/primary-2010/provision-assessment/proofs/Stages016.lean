import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/141/170/319/204/0", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/293/350/225", "320/141/293/350/227", "320/141/293/350/228", "320/141/293/350/230", "320/141/293/350/232", "320/141/293/350/234", "320/141/293/350/236", "320/141/293/350/238", "320/141/293/349/306", "320/141/293/349/1"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/160"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/168"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/173"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/177"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/181"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/183"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/186"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/190"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/198"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/205"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/210"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/213"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/216"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/219"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/222"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/225"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/227"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/228"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/230"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/232"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/234"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/236"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/238"), (some "351/141/170/319/204/0"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/240"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/240"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/240"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/243"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/243"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/244"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/244"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/245"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/245"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/248"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/248"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/249"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/249"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/251"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/251"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/252"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/252"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/253"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/253"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/254"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/254"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/255"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/255"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/256"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/256"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/259"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/259"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/260"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/260"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/261"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/261"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/263"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/263"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/265"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/265"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/266"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/266"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/267"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/267"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/269"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/269"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/270"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/270"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/271"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/271"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/272"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/272"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/274"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/274"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/275"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/275"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/276"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/276"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/279"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/279"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/281"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/281"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/282"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/282"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/283"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/283"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/285"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/285"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/286"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/286"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/287"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/287"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/288"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/288"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/290"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/290"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/291"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/291"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
