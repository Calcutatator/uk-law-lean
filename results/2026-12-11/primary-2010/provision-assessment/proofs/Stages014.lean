import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"351/141/174/319/231/326", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/42", "320/141/250/350/44"], []⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"351/142/261/319/204/321", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/350/45/0", "320/141/250/350/45/138", "320/141/250/350/45/204"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"351/141/174/319/138/322", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/45/231"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/141/174/319/138/323", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/46"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"351/141/174/319/138/324", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/48", "320/141/250/350/49", "320/141/250/350/50", "320/141/250/350/51", "320/141/250/350/52", "320/141/250/350/53", "320/141/250/350/56", "320/141/250/350/57", "320/141/250/350/59", "320/141/250/350/60", "320/141/250/350/61", "320/141/250/350/62", "320/141/250/350/63", "320/141/250/350/65", "320/141/250/350/66", "320/141/250/350/67"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"351/142/261/319/204/322", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/350/69"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"351/141/174/319/138/325", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/70", "320/141/250/350/71", "320/141/250/350/72", "320/141/250/350/73", "320/141/250/350/74", "320/141/250/350/75"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"351/142/261/319/138/318", ⟨2011, 2, 24, by decide +kernel⟩, ⟨["320/141/250/350/79", "320/141/250/350/80", "320/141/250/350/83", "320/141/250/350/85"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"351/141/174/319/138/326", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/86", "320/141/250/350/87", "320/141/250/350/89"], []⟩, (some [.scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"351/142/261/319/138/321", ⟨2011, 2, 24, by decide +kernel⟩, ⟨["320/141/250/350/93"], []⟩, (some [.scotland]), .qualified⟩,
  ⟨"351/142/261/319/138/321", ⟨2011, 2, 24, by decide +kernel⟩, ⟨["320/141/250/349/231/343/1", "320/141/250/349/231/343/14", "320/141/250/349/231/343/30", "320/141/250/349/231/343/43"], []⟩, (some [.scotland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"351/142/261/319/204/323", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/350/93"], []⟩, (some [.scotland]), .qualified⟩,
  ⟨"351/142/261/319/204/323", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/349/231/343/0", "320/141/250/349/231/343/138", "320/141/250/349/231/343/204"], []⟩, (some [.scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"351/141/174/319/138/327", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/93"], []⟩, (some [.scotland]), .qualified⟩,
  ⟨"351/141/174/319/138/327", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/349/231/343/250", "320/141/250/349/231/343/264", "320/141/250/349/231/343/278", "320/141/250/349/231/343/293", "320/141/250/349/231/343/306"], []⟩, (some [.scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"351/142/261/319/204/318", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/350/139", "320/141/250/350/160", "320/141/250/350/168", "320/141/250/350/173", "320/141/250/350/177", "320/141/250/350/181", "320/141/250/350/183", "320/141/250/350/186", "320/141/250/350/190", "320/141/250/350/198", "320/141/250/350/205", "320/141/250/350/210", "320/141/250/350/213", "320/141/250/350/216", "320/141/250/350/219", "320/141/250/350/222", "320/141/250/350/225", "320/141/250/350/227", "320/141/250/350/228", "320/141/250/350/230", "320/141/250/350/232", "320/141/250/350/234", "320/141/250/350/236", "320/141/250/350/238", "320/141/250/350/240", "320/141/250/350/243", "320/141/250/350/244", "320/141/250/350/245", "320/141/250/350/248", "320/141/250/350/249", "320/141/250/350/251", "320/141/250/350/252", "320/141/250/350/253", "320/141/250/350/254", "320/141/250/350/255", "320/141/250/350/256", "320/141/250/350/259", "320/141/250/350/260", "320/141/250/350/261", "320/141/250/350/263", "320/141/250/350/265", "320/141/250/350/266", "320/141/250/350/267", "320/141/250/350/269"], []⟩, (some [.scotland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"351/141/174/319/138/318", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/204", "320/141/250/350/231", "320/141/250/350/250", "320/141/250/350/264", "320/141/250/350/278", "320/141/250/350/293", "320/141/250/350/306", "320/141/250/350/1", "320/141/250/350/14", "320/141/250/350/30", "320/141/250/350/43", "320/141/250/350/55", "320/141/250/350/68", "320/141/250/350/82", "320/141/250/350/96", "320/141/250/350/112"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/44"), (some "351/141/174/319/231/326"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/45/0"), (some "351/142/261/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/45/138"), (some "351/142/261/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/45/204"), (some "351/142/261/319/204/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/45/231"), (some "351/141/174/319/138/322"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/46"), (some "351/141/174/319/138/323"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/48"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/49"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/50"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/51"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/52"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/53"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/56"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/57"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/59"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/60"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/61"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/62"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/63"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/65"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/66"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/67"), (some "351/141/174/319/138/324"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/69"), (some "351/142/261/319/204/322"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/70"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/71"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/72"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/73"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/74"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/75"), (some "351/141/174/319/138/325"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/79"), (some "351/142/261/319/138/318"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/80"), (some "351/142/261/319/138/318"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/83"), (some "351/142/261/319/138/318"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/85"), (some "351/142/261/319/138/318"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/350/86"), (some "351/141/174/319/138/326"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/87"), (some "351/141/174/319/138/326"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/89"), (some "351/141/174/319/138/326"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/93"), (some "351/142/261/319/138/321"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/350/93"), (some "351/142/261/319/204/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/350/93"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/0"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/138"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/204"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/231"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/250"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/264"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/278"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/293"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/306"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/349/138/343/1"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/14"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/138/343/30"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/231/343/1"), (some "351/142/261/319/138/321"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/231/343/14"), (some "351/142/261/319/138/321"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/30"), (some "351/142/261/319/138/321"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/43"), (some "351/142/261/319/138/321"), (some ⟨2011, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/0"), (some "351/142/261/319/204/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/138"), (some "351/142/261/319/204/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/204"), (some "351/142/261/319/204/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/250"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/264"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/349/231/343/278"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/293"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/349/231/343/306"), (some "351/141/174/319/138/327"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/204"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/231"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/250"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/264"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/278"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/293"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/306"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/1"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/14"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/30"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/43"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/55"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/68"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/82"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/96"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/112"), (some "351/141/174/319/138/318"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/139"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/160"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/168"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/173"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/177"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/181"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/183"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/186"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/190"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/198"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/205"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/210"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/213"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/216"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/219"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/222"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/225"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
