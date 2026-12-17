import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/143/197/319/204/0/322", ⟨2013, 11, 30, by decide +kernel⟩, ⟨["320/141/55/350/0", "320/141/55/350/138", "320/141/55/350/204", "320/141/55/350/231", "320/141/55/350/250", "320/141/55/350/264", "320/141/55/350/278", "320/141/55/350/293", "320/141/55/350/306", "320/141/55/350/1", "320/141/55/350/14", "320/141/55/350/30", "320/141/55/350/43", "320/141/55/350/55", "320/141/55/350/68", "320/141/55/350/82", "320/141/55/350/96", "320/141/55/350/112", "320/141/55/350/125", "320/141/55/350/139", "320/141/55/350/160", "320/141/55/350/168", "320/141/55/350/173", "320/141/55/350/177", "320/141/55/350/181", "320/141/55/350/183", "320/141/55/350/186", "320/141/55/350/190", "320/141/55/350/198", "320/141/55/350/205", "320/141/55/350/210", "320/141/55/350/213", "320/141/55/350/216", "320/141/55/350/219", "320/141/55/350/222", "320/141/55/350/225", "320/141/55/350/227", "320/141/55/350/228", "320/141/55/350/230", "320/141/55/350/232", "320/141/55/350/234", "320/141/55/350/236", "320/141/55/350/238", "320/141/55/350/240", "320/141/55/350/243", "320/141/55/350/244", "320/141/55/350/245", "320/141/55/350/248", "320/141/55/350/249", "320/141/55/350/251", "320/141/55/350/252", "320/141/55/350/253", "320/141/55/350/256", "320/141/55/350/259", "320/141/55/349/0", "320/141/55/349/138", "320/141/55/349/204", "320/141/55/349/231"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/204/343/43"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/204/343/55"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/250/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/293/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/293/323"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/306/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/1/321"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/14/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/14/321"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/14/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/14/323"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/30/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/231/343/204/30/321"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/323"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/324"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/68/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/82/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/82/321"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/210/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/213/318"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/216"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/225/322"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/225/323"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/231/343/204/225/324"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/225/325"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/225/326"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/225/333"), none, (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/250/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/293/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/306/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/14/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/30/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/318"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/323"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/55/324"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/231/343/204/55/322/328"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/68/321"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/68/322"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/82/321"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/173"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/210/322"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/55/349/231/343/204/210/328"), (some "351/143/197/319/204/0/322"), (some ⟨2013, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 5),
  (⟨(some "320/141/55/350/0/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/0/138"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/0/231"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/0/204"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/0/204"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/138/0"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/138/138"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/138/138"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/216"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/219"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/222"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/225"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/227"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/228"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/230"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/236"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/350/238"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/240"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/243"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/244"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/245"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/248/278"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/248/278"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/249/231"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/251/138"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/256"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/350/256"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/0"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/138"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/0"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/204"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/250/321"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/264"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/278"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/293/318"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/293/321"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/306/321"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/43"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/96"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/55/349/231/343/204/112"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/125"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/139"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/160"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/168"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/177"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/181"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/198"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/205"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/213/321"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/213/322"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/55/349/231/343/204/213/323"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
