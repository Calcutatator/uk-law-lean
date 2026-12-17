import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/142/189/319/138/323", ⟨2011, 8, 15, by decide +kernel⟩, ⟨["320/141/293/349/138"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"351/142/189/319/138/324", ⟨2011, 8, 15, by decide +kernel⟩, ⟨["320/141/293/349/204"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/0/343/204"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/231"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/250"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/264"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/278"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/293"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/306"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/1"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/14"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/30"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/43"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/55"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/0/343/68"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/82"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/96"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/112"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/125"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/139"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/160"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/168"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/173"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/177"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/181"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/183"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/0/343/186"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/190"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/198"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/205"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/0/343/210"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/138/343/0"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/138"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/204"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/231"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/250"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/264"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/278"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/138/343/293"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/306"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/1"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/14"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/30"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/43"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/55"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/68"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/82"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/96"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/112"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/125"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/138/343/139"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/138/343/160"), (some "351/142/189/319/138/323"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/0"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/138"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/204"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/231"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/250"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/264"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/278"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/204/343/293"), (some "351/142/189/319/138/324"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/293/349/231/343/0"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/138"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/231/343/204"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/293"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/306"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/1"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/14"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/30"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/43"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/68"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/139"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/160"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/168"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/173"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/231/343/177"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/181"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/183"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/186"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/190"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/198"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/205"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/210"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/213"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/216"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/231/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/306"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/55"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/82"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/96"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/112"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/231/343/125"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/250"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/264"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/278/343/0"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
