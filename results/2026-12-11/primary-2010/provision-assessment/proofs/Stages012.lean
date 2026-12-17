import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/141/279/319/138", ⟨2010, 4, 5, by decide +kernel⟩, ⟨["320/141/138/350/0", "320/141/138/350/138", "320/141/138/350/204", "320/141/138/350/231", "320/141/138/350/250", "320/141/138/350/264", "320/141/138/350/278", "320/141/138/350/293", "320/141/138/350/306", "320/141/138/350/1", "320/141/138/350/14", "320/141/138/350/30", "320/141/138/350/43", "320/141/138/350/55", "320/141/138/350/68", "320/141/138/350/82", "320/141/138/350/96", "320/141/138/350/112", "320/141/138/349/0", "320/141/138/349/138", "320/141/138/349/204"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/86"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/89"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/0/343/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/0/343/138"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/204"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/231"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/250"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/278"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/14"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/30"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/43"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/349/138/343/55"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/68"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/138"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/293"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/306"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/349/138/343/1"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/204/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/204/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/231"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/250/0/321"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/264/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/138"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/204"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/231"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/250"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/264"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/278"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/293"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/306"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/1"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/112/350/14"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/30"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/43"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/55"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/68"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/112/350/82"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/138/350/0"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/138"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/204"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/231"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/250"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/264"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/138/350/278"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/293"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/306"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/1"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/14"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/30"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/43"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/55"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/68"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/82"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/96"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/350/112"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/138/349/0/343/0"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/138"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/204"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/231"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/250"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/264"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/278"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/293"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/306"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/1"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/14"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/0/343/30"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/138/349/138/343/0"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/138"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/204"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/231"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/250"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/264"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/278"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/293"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/306"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/1"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/14"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/138/343/30"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/138/349/138/343/43"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/0"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/138"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/204"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/231"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/250"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/138/349/204/343/264"), (some "351/141/279/319/138"), (some ⟨2010, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/204/350/0"), (some "351/144/228/319/138"), (some ⟨2013, 2, 26, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/0"), (some "351/144/228/319/138"), (some ⟨2013, 4, 29, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/0"), (some "351/144/228/319/138"), (some ⟨2015, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/138"), (some "351/144/228/319/138"), (some ⟨2013, 2, 26, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/138"), (some "351/144/228/319/138"), (some ⟨2013, 4, 29, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
