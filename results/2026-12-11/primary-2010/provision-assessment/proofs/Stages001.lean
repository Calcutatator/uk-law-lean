import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"351/146/217/319/138/318", ⟨2015, 10, 19, by decide +kernel⟩, ⟨["320/141/43/350/0", "320/141/43/350/138", "320/141/43/350/204", "320/141/43/350/231", "320/141/43/350/250", "320/141/43/350/264", "320/141/43/350/278", "320/141/43/350/293", "320/141/43/350/306", "320/141/43/350/1", "320/141/43/350/14", "320/141/43/350/30", "320/141/43/350/43"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"351/141/218/319/138", ⟨2010, 10, 6, by decide +kernel⟩, ⟨["320/141/43/350/228", "320/141/43/350/314"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/141/224/319/138/321", ⟨2010, 12, 1, by decide +kernel⟩, ⟨["320/141/43/350/238", "320/141/43/350/240", "320/141/43/350/269"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"351/141/229/319/138", ⟨2010, 11, 5, by decide +kernel⟩, ⟨["320/141/43/350/297"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"351/144/163/319/138", ⟨2013, 7, 8, by decide +kernel⟩, ⟨["320/141/43/350/4/0", "320/141/43/350/4/138"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/30"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/43"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/55/0"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/55/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/55/138"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/68"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/82"), none, (some ⟨2011, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/96"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/125"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/139"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/160"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/168"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/173"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/177"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/181"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/183"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/186"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/190"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/198"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/205"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/210"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/213"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/216"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/219"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/222"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/225"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/227"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/228"), (some "351/141/218/319/138"), (some ⟨2010, 10, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/43/350/230"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/232"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/234"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/236"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/238"), (some "351/141/224/319/138/321"), (some ⟨2010, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/43/350/240"), (some "351/141/224/319/138/321"), (some ⟨2010, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/43/350/243"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/244"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/245"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/248"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/249"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/251"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/252"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/253"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/254"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/255"), none, (some ⟨2011, 6, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/256"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/259"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/260"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/261"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/263"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/265"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/266"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/267"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/269"), (some "351/141/224/319/138/321"), (some ⟨2010, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/43/350/270"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/271"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/272"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/274"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/275"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/276"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/279"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/281"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/282"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/283"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/285"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/286"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/287"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/288/0"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .targetUnresolved, [], 2),
  (⟨(some "320/141/43/350/288/138/321"), none, (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/288/138/322"), none, (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/290"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/291"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/294"), none, (some ⟨2011, 4, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/294"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/295"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/296"), none, (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/297"), (some "351/141/229/319/138"), (some ⟨2010, 11, 5, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/299"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/300"), none, (some ⟨2011, 6, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/301"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/302"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/304"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/305"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/307"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/308"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/310"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/311"), none, (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/312"), none, (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/313"), none, (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/314"), (some "351/141/218/319/138"), (some ⟨2010, 10, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 10, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/43/350/317"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/2"), none, (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/3"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/4/0"), (some "351/144/163/319/138"), (some ⟨2013, 7, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/4/138"), (some "351/144/163/319/138"), (some ⟨2013, 7, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/4/0"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
