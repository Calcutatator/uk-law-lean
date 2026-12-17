import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/142/113/319/250/318", ⟨2011, 6, 1, by decide +kernel⟩, ⟨["320/141/82/350/31"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"351/142/113/319/250/321", ⟨2011, 6, 1, by decide +kernel⟩, ⟨["320/141/82/350/32"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/142/113/319/250/322", ⟨2011, 6, 1, by decide +kernel⟩, ⟨["320/141/82/350/33"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"351/142/113/319/278", ⟨2011, 9, 1, by decide +kernel⟩, ⟨["320/141/82/350/37", "320/141/82/350/38"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"351/142/113/319/264", ⟨2011, 6, 30, by decide +kernel⟩, ⟨["320/141/82/350/46"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"351/142/113/319/250/323", ⟨2011, 6, 1, by decide +kernel⟩, ⟨["320/141/82/350/47"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"351/142/113/319/231/318", ⟨2011, 5, 1, by decide +kernel⟩, ⟨["320/141/82/350/48", "320/141/82/350/49", "320/141/82/350/50", "320/141/82/350/51", "320/141/82/350/52", "320/141/82/350/53"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"351/142/113/319/231/321", ⟨2011, 5, 1, by decide +kernel⟩, ⟨["320/141/82/350/56"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/350/6"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/8"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/17"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/18"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/20"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/28"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/31"), (some "351/142/113/319/250/318"), (some ⟨2011, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/32"), (some "351/142/113/319/250/321"), (some ⟨2011, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/33"), (some "351/142/113/319/250/322"), (some ⟨2011, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/36"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/37"), (some "351/142/113/319/278"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/38"), (some "351/142/113/319/278"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 9, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "320/141/82/350/44"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/45"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/46"), (some "351/142/113/319/264"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/47"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/47"), (some "351/142/113/319/250/323"), (some ⟨2011, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/82/350/48"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/49"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/50"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/51"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/52"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/82/350/53"), (some "351/142/113/319/231/318"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 5, 1, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/350/56"), (some "351/142/113/319/231/321"), (some ⟨2011, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "320/141/82/350/57"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/59"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/60"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/61"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/62"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/0/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/0/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/0/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/0/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/0/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/349/138/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/138/343/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/204/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/349/231/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/293"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/306"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/1"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/14"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/231/343/30"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/349/250/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/250/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/250/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/250/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/250/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/264/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/264/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/264/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/264/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/264/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/293/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/293/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/349/293/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/293/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/293/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/349/293/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/1/138"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/1/204"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/1/231"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/1/250"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/1/264"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/14"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/96"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/210"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/82/350/213"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/216"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/219"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/222"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/225"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/227"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/228"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/230"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/232"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/234"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/238"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/82/350/244"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
