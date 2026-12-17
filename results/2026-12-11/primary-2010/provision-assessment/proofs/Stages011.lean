import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"351/141/241/319/138", ⟨2011, 1, 3, by decide +kernel⟩, ⟨["320/141/96/350/60"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"351/143/193/319/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["320/141/96/350/62", "320/141/96/350/63"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/143/308/319/138/318", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["320/141/96/350/72"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"351/143/125/319/138/318", ⟨2012, 2, 22, by decide +kernel⟩, ⟨["320/141/96/350/72/318"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"351/142/114/319/138", ⟨2011, 3, 20, by decide +kernel⟩, ⟨["320/141/96/350/72/318"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"351/143/125/319/138/321", ⟨2012, 2, 22, by decide +kernel⟩, ⟨["320/141/96/350/72/321"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"351/143/308/319/138/321", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["320/141/96/350/74"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"351/143/125/319/138/322", ⟨2012, 2, 22, by decide +kernel⟩, ⟨["320/141/96/350/74/318", "320/141/96/350/74/321"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"351/143/125/319/138/323", ⟨2012, 2, 22, by decide +kernel⟩, ⟨["320/141/96/350/74/322"], []⟩, (some [.scotland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"351/143/193/319/204", ⟨2013, 6, 1, by decide +kernel⟩, ⟨["320/141/96/350/79"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/295"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/296"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/297"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/299"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/300"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/301"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/302"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/304"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/305"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/307"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/308"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/309"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/310"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/311"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/312"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/313"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/314"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/316"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/317"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/2"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/3"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/4"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/5"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/6"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/7"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/8"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/11"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/12/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/12/138"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/12/231"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/12/204"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/12/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "320/141/96/350/13/231"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/13/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/15"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/17"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/18"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/19"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/20"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/22"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/23"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/25"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/27"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/28"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/31"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/32"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/33"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/34"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/35"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/36"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/37"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/38"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/41"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/42"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/44"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/45"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/46"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/47"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/48"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/49"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/50"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/51"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/52"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/53"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/56"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/57"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/59"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/60"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/60"), (some "351/141/241/319/138"), (some ⟨2011, 1, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/61"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/62"), (some "351/143/193/319/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/63"), (some "351/143/193/319/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/66"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/67"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/69"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/70"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/71/0"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/71/138"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/71/204"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/72/318"), (some "351/143/308/319/138/318"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/72/318"), (some "351/143/125/319/138/318"), (some ⟨2012, 2, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/72/318"), (some "351/142/114/319/138"), (some ⟨2011, 3, 20, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/72/321"), (some "351/143/125/319/138/321"), (some ⟨2012, 2, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 2, 22, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/96/350/73"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "351/143/308/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities7, .targetUnresolved, [], 1),
  (⟨none, (some "351/143/125/319/138/322"), (some ⟨2012, 2, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities8, .targetUnresolved, [], 1),
  (⟨(some "320/141/96/350/74/322"), (some "351/143/125/319/138/323"), (some ⟨2012, 2, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 2, 22, by decide +kernel⟩], 1),
  (⟨(some "320/141/96/350/75"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/77"), (some "351/142/218/319/138"), (some ⟨2011, 10, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/79"), (some "351/143/193/319/204"), (some ⟨2013, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "320/141/96/350/79"), (some "351/142/218/319/138"), (some ⟨2011, 10, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/80"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/83"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/86"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/96/350/86"), none, (some ⟨2011, 3, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
