import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/142/96/319/204/318", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/1/344/138", "320/141/1/350/186", "320/141/1/350/190", "320/141/1/350/198", "320/141/1/350/205", "320/141/1/350/210", "320/141/1/350/213", "320/141/1/350/216", "320/141/1/350/219", "320/141/1/350/222", "320/141/1/350/225", "320/141/1/350/227", "320/141/1/349/138"], []⟩, (some [.scotland]), .remainder⟩,
  ⟨"351/142/96/319/204/318", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/1/350/186/138/321", "320/141/1/350/186/138/322", "320/141/1/350/186/138/323", "320/141/1/350/186/138/324", "320/141/1/350/186/138/325", "320/141/1/350/186/231", "320/141/1/350/186/250", "320/141/1/350/186/264", "320/141/1/350/216", "320/141/1/350/219", "320/141/1/350/222", "320/141/1/350/225", "320/141/1/349/204", "320/141/1/349/231"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"351/142/96/319/231/318", ⟨2011, 1, 26, by decide +kernel⟩, ⟨["320/141/1/350/186/0", "320/141/1/350/186/138/318", "320/141/1/350/186/204"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"351/142/96/319/231/321", ⟨2011, 1, 26, by decide +kernel⟩, ⟨["320/141/1/350/190", "320/141/1/350/198", "320/141/1/350/205", "320/141/1/350/210", "320/141/1/350/213"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"351/142/96/319/231/322", ⟨2011, 1, 26, by decide +kernel⟩, ⟨["320/141/1/350/227"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"351/142/96/319/204/321", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/1/344/231", "320/141/1/350/248", "320/141/1/350/249", "320/141/1/350/251", "320/141/1/350/252", "320/141/1/350/253", "320/141/1/350/254"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"351/142/96/319/204/322", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/1/344/250", "320/141/1/350/255"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"351/142/96/319/204/323", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/1/350/256/204"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"351/152/223/319/138", ⟨2021, 11, 8, by decide +kernel⟩, ⟨["320/141/43/350/316"], []⟩, (some [.scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"351/149/4/319/138/318", ⟨2018, 6, 29, by decide +kernel⟩, ⟨["320/141/43/350/118"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"351/149/4/319/138/321", ⟨2018, 6, 29, by decide +kernel⟩, ⟨["320/141/43/350/135"], []⟩, (some [.scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"351/148/242/319/138", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["320/141/43/350/111"], []⟩, (some [.scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"351/146/108/319/138/318", ⟨2015, 5, 7, by decide +kernel⟩, ⟨["320/141/43/350/0/0"], []⟩, (some [.scotland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"351/146/217/319/138/318", ⟨2015, 10, 19, by decide +kernel⟩, ⟨["320/141/43/350/0", "320/141/43/350/138", "320/141/43/350/204", "320/141/43/350/231", "320/141/43/350/250", "320/141/43/350/264", "320/141/43/350/278", "320/141/43/350/293", "320/141/43/350/306", "320/141/43/350/1", "320/141/43/350/14", "320/141/43/350/30", "320/141/43/350/43"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"351/146/108/319/138/321", ⟨2015, 5, 7, by decide +kernel⟩, ⟨["320/141/43/350/0/138"], []⟩, (some [.scotland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/0/350/0"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/204"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/231"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/250"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/264"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/278"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/293"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/306"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/1"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/14"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/30"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/43"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/0/350/55"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/68"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/82"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/96"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/112"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/125"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/139"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/160"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/168"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/173"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/177"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/181"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/0/350/183"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/186"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/190"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/198"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/205"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/0/350/225"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 85),
  (⟨(some "320/141/0/349/138"), (some "351/141/132/319/138"), (some ⟨2010, 6, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .targetUnresolved, [], 2),
  (⟨none, (some "351/142/96/319/231/318"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .targetUnresolved, [], 1),
  (⟨(some "320/141/1/350/190"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/190"), (some "351/142/96/319/231/321"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 97 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/1/350/198"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/198"), (some "351/142/96/319/231/321"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/205"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/205"), (some "351/142/96/319/231/321"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/210"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/210"), (some "351/142/96/319/231/321"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/213"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/213"), (some "351/142/96/319/231/321"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/216"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/219"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/222"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/225"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/1/350/227"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/227"), (some "351/142/96/319/231/322"), (some ⟨2011, 1, 26, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/350/248"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/249"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/251"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/252"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/253"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/254"), (some "351/142/96/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/255"), (some "351/142/96/319/204/322"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/350/256/204"), (some "351/142/96/319/204/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/1/349/138/343/0"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/138/343/138"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/1/349/138/343/204"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/138/343/231"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/138/343/250"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/138/343/264"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/0"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/138"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/204"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/231"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/250"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/264"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/278"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/204/343/293"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/1/349/231/343/0"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/231/343/138"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/231/343/204"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/231/343/231"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/1/349/231/343/250"), (some "351/142/96/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/316"), (some "351/152/223/319/138"), (some ⟨2021, 11, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2021, 11, 8, by decide +kernel⟩], 1),
  (⟨none, (some "351/149/4/319/138/318"), (some ⟨2018, 6, 29, by decide +kernel⟩), none, .remainder⟩, authorities9, .targetUnresolved, [], 1),
  (⟨(some "320/141/43/350/118/231"), (some "351/149/4/319/138/318"), (some ⟨2018, 6, 29, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/118/250"), (some "351/149/4/319/138/318"), (some ⟨2018, 6, 29, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/135"), (some "351/149/4/319/138/321"), (some ⟨2018, 6, 29, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/111"), (some "351/148/242/319/138"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/0/0"), (some "351/146/108/319/138/318"), (some ⟨2015, 5, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2015, 5, 7, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/43/350/0/138"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/0/138"), (some "351/146/108/319/138/321"), (some ⟨2015, 5, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "320/141/43/350/138"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/204"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/231"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/250"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/264"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/278"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/293"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/306"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/1"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "320/141/43/350/14"), (some "351/146/217/319/138/318"), (some ⟨2015, 10, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .remainderStartAgrees, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
