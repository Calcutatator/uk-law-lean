import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/143/197/319/204/0/322", ⟨2013, 11, 30, by decide +kernel⟩, ⟨["320/141/55/350/0", "320/141/55/350/138", "320/141/55/350/204", "320/141/55/350/231", "320/141/55/350/250", "320/141/55/350/264", "320/141/55/350/278", "320/141/55/350/293", "320/141/55/350/306", "320/141/55/350/1", "320/141/55/350/14", "320/141/55/350/30", "320/141/55/350/43", "320/141/55/350/55", "320/141/55/350/68", "320/141/55/350/82", "320/141/55/350/96", "320/141/55/350/112", "320/141/55/350/125", "320/141/55/350/139", "320/141/55/350/160", "320/141/55/350/168", "320/141/55/350/173", "320/141/55/350/177", "320/141/55/350/181", "320/141/55/350/183", "320/141/55/350/186", "320/141/55/350/190", "320/141/55/350/198", "320/141/55/350/205", "320/141/55/350/210", "320/141/55/350/213", "320/141/55/350/216", "320/141/55/350/219", "320/141/55/350/222", "320/141/55/350/225", "320/141/55/350/227", "320/141/55/350/228", "320/141/55/350/230", "320/141/55/350/232", "320/141/55/350/234", "320/141/55/350/236", "320/141/55/350/238", "320/141/55/350/240", "320/141/55/350/243", "320/141/55/350/244", "320/141/55/350/245", "320/141/55/350/248", "320/141/55/350/249", "320/141/55/350/251", "320/141/55/350/252", "320/141/55/350/253", "320/141/55/350/256", "320/141/55/350/259", "320/141/55/349/0", "320/141/55/349/138", "320/141/55/349/204", "320/141/55/349/231"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/349/278/343/294"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/295"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/296"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/297"), none, (some ⟨2011, 3, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/231"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/250"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/43"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/248"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/249"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/43/349/278/343/301"), none, (some ⟨2010, 12, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/204"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/231"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .targetUnresolved, [], 4),
  (⟨(some "320/141/55/350/231/138"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/231/204"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/231/1"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/231/14"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/250"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/250"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/264/0"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/264/138"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 5),
  (⟨(some "320/141/55/350/278/138"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/293"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 19 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/306"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/1/0"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/1/138"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/1/204"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/1/231"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/1/250"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/1/264"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/1/278"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/1/293"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/14"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/14"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/30"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/30/138/321"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/43"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .targetUnresolved, [], 2),
  (⟨(some "320/141/55/350/55/204"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/68"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/82"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/96"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/112"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/125"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/139"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/160/0"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/160/138"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/160/231"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/160/250"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/160/204"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/168"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/173"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/181"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/181"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/186"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/190"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/190"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/198/0"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/198/138"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/198/204"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/198/231"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/198/250"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/198/264"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/205"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/210"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/213"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/213"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/219"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/219"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/227"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/227"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/230"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/230"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/244"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/244"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/350/245"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/249/231"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/249/278"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/253"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/256"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/256"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/204/343/231"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/250"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/204/343/30"), none, (some ⟨2012, 10, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/0"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/138"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/204"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/231"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/250"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/264"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/278"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/293"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/306"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/1"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/14"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
