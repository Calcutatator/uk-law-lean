import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/146/217/319/138/321", ⟨2015, 10, 19, by decide +kernel⟩, ⟨["320/141/43/349/0"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"351/146/108/319/138/322", ⟨2015, 5, 7, by decide +kernel⟩, ⟨["320/141/43/349/0/343/138"], []⟩, (some [.scotland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/122"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/123/0"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/123/204"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/123/138"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/124"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/126"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/127"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/128"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/129"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/131"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/132/138"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/132/204"), none, (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/132/204"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/133"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/136"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/137"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/350/157"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/0/343/0"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/138"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/204"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/231"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/250"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/264"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/278"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/0/343/293"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/306"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/1"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/14"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/30"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/43"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/55"), (some "351/146/217/319/138/321"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/349/0/343/138"), (some "351/146/108/319/138/322"), (some ⟨2015, 5, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/349/138/343/0"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/138"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/204"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/231"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/138/343/250"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/264"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/278"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/293"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/306"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/1"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/14"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/30"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/43"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/55"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/68"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/82"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/138/343/96"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/112"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/125"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/139"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/160"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/168"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/173"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/177"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/181"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/183"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/186"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/190"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/138/343/198"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/205"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/210"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/213"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/216"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/219"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/222"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/225"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/227"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/228"), none, (some ⟨2010, 11, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/230"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/232"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/138/343/234"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/236"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/238"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/240"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/243"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/244"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/245"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/248"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/249"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/251"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/252"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/138/343/253"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/138/343/254"), none, (some ⟨2011, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/0"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/138"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/204"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/231"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/250"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/264"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/278"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/293"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/306"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/1"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/231/343/14"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
