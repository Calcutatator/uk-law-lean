import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/144/8/319/204", ⟨2013, 4, 29, by decide +kernel⟩, ⟨["320/141/204/350/306"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"351/144/188/319/138", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["320/141/250/350/93"], []⟩, (some [.scotland]), .qualified⟩,
  ⟨"351/144/188/319/138", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["320/141/250/349/231/343/231"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/141/174/319/138/321", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/274", "320/141/250/350/275", "320/141/250/350/276", "320/141/250/350/279", "320/141/250/350/281", "320/141/250/350/282", "320/141/250/350/283", "320/141/250/350/285", "320/141/250/350/286", "320/141/250/350/287", "320/141/250/350/288", "320/141/250/350/290", "320/141/250/350/291", "320/141/250/350/294", "320/141/250/350/295", "320/141/250/350/296", "320/141/250/350/297", "320/141/250/350/299", "320/141/250/350/300", "320/141/250/350/301", "320/141/250/350/302", "320/141/250/350/304", "320/141/250/350/305", "320/141/250/350/307", "320/141/250/350/308", "320/141/250/350/309", "320/141/250/350/310", "320/141/250/350/311", "320/141/250/350/312", "320/141/250/350/313", "320/141/250/350/314", "320/141/250/350/316", "320/141/250/350/317", "320/141/250/350/2", "320/141/250/350/3", "320/141/250/350/4", "320/141/250/350/5", "320/141/250/350/6", "320/141/250/350/7"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"351/141/174/319/231/318", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/11", "320/141/250/350/12", "320/141/250/350/13"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"351/141/174/319/204/318", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["320/141/250/350/15", "320/141/250/350/17", "320/141/250/350/18"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"351/141/174/319/231/321", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/19"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"351/141/174/319/204/321", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["320/141/250/350/20", "320/141/250/350/22", "320/141/250/350/23"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"351/141/174/319/231/322", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/25", "320/141/250/350/27", "320/141/250/350/28"], []⟩, (some [.scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"351/141/174/319/204/322", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["320/141/250/350/31"], []⟩, (some [.scotland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"351/141/174/319/231/323", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/32"], []⟩, (some [.scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"351/141/174/319/204/323", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["320/141/250/350/33", "320/141/250/350/34", "320/141/250/350/35", "320/141/250/350/36"], []⟩, (some [.scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"351/141/174/319/231/324", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/37", "320/141/250/350/38"], []⟩, (some [.scotland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"351/141/174/319/231/325", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/41/0", "320/141/250/350/41/138", "320/141/250/350/41/204"], []⟩, (some [.scotland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"351/141/174/319/204/324", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["320/141/250/350/41/231"], []⟩, (some [.scotland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"351/141/174/319/231/326", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["320/141/250/350/42", "320/141/250/350/44"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/204/350/138"), (some "351/144/228/319/138"), (some ⟨2015, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/204"), (some "351/144/228/319/138"), (some ⟨2013, 2, 26, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/204"), (some "351/144/228/319/138"), (some ⟨2013, 4, 29, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/204"), (some "351/144/228/319/138"), (some ⟨2015, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/231"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/293"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/293"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/306"), (some "351/144/8/319/204"), (some ⟨2013, 4, 29, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/204/350/1"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/14"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/14"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/30"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/43"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/55"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/68"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/82"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/96"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/112"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/125"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/125"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/204/350/139"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/160"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/168"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/173"), none, (some ⟨2011, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/177"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/181"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/183"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/186"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/186"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/190"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/198"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/205"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/204/350/210"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/213"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/216"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/219"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/222"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/225"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/227"), none, (some ⟨2010, 12, 22, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/228"), none, (some ⟨2010, 11, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/228"), none, (some ⟨2010, 12, 22, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/230"), none, (some ⟨2010, 11, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/350/230"), none, (some ⟨2010, 12, 22, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/204/349/0/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/204"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/231"), none, (some ⟨2010, 10, 24, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/293"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/306"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/1"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/204/349/0/343/14"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/93"), (some "351/144/188/319/138"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/250/349/231/343/231"), (some "351/144/188/319/138"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/316"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/317"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/2"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/3"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/4"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/5"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/6"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/7"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/11"), (some "351/141/174/319/231/318"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/12"), (some "351/141/174/319/231/318"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/13"), (some "351/141/174/319/231/318"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/15"), (some "351/141/174/319/204/318"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/17"), (some "351/141/174/319/204/318"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/18"), (some "351/141/174/319/204/318"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/19"), (some "351/141/174/319/231/321"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/20"), (some "351/141/174/319/204/321"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/22"), (some "351/141/174/319/204/321"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/23"), (some "351/141/174/319/204/321"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/25"), (some "351/141/174/319/231/322"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/27"), (some "351/141/174/319/231/322"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/28"), (some "351/141/174/319/231/322"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/31"), (some "351/141/174/319/204/322"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/32"), (some "351/141/174/319/231/323"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/33"), (some "351/141/174/319/204/323"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/34"), (some "351/141/174/319/204/323"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/35"), (some "351/141/174/319/204/323"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/36"), (some "351/141/174/319/204/323"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/37"), (some "351/141/174/319/231/324"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/38"), (some "351/141/174/319/231/324"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/41/0"), (some "351/141/174/319/231/325"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/41/138"), (some "351/141/174/319/231/325"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/41/204"), (some "351/141/174/319/231/325"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/41/231"), (some "351/141/174/319/204/324"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/42"), (some "351/141/174/319/231/326"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
