import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/143/76/319/204/323", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/204"], ["356/141/68/349/204/343/96/250/323"]⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"357/143/166/319/138/321", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["356/141/68/350/316", "356/141/68/349/43/343/138", "356/141/68/349/43/343/250"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"357/143/76/319/204/324", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/82"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"357/142/9/319/138/325", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/349/112"], ["356/141/68/349/112/343/138/138/327"]⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/313/319/138/323", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/68/349/125"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/143/76/319/204/325", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/168"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"357/143/76/319/204/326", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/173"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/9/319/138/327", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/349/186"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/167/319/138", ⟨2010, 9, 3, by decide +kernel⟩, ⟨["356/141/68/350/313/306/321"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/101/319/138", ⟨2010, 7, 5, by decide +kernel⟩, ⟨["356/141/82/350/0", "356/141/82/350/138"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"340/152/49/319/138", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["356/141/96/350/43"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"357/152/268/319/138", ⟨2021, 6, 1, by decide +kernel⟩, ⟨["356/141/96/350/43"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/235/319/138/318", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/0"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/142/235/319/138/321", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/138", "356/141/96/350/204", "356/141/96/350/231", "356/141/96/350/250"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/142/235/319/138/321", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/250"], ["356/141/96/350/250/0"]⟩, (some [.northernIreland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/142/235/319/138/322", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/264/0"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/142/235/319/138/323", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/264/138"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"357/142/235/319/138/324", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/264/204", "356/141/96/350/264/231"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"357/142/235/319/138/325", ⟨2011, 3, 7, by decide +kernel⟩, ⟨["356/141/96/350/278"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities19 : List StartAuthority := [⟨"357/145/247/319/138/318", ⟨2014, 3, 8, by decide +kernel⟩, ⟨["356/141/96/350/177", "356/141/96/350/181", "356/141/96/350/183", "356/141/96/350/186", "356/141/96/350/190", "356/141/96/350/198", "356/141/96/350/205"], []⟩, (some [.england, .wales]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/82"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/96"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/112"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/125"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/139"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/160"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/168"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/173"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/177"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/181"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/183"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/186"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/190"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/198"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/205"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/210"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/213"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/216"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/219"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/222"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/306"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/278/343/231"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/278/343/250"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/278/343/264"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/306/343/82"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/30/343/250"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/43/343/138"), (some "357/143/166/319/138/321"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/250"), (some "357/143/166/319/138/321"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/82/343/0"), (some "357/143/76/319/204/324"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/82/343/138"), (some "357/143/76/319/204/324"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/0"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/0"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/138"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/204"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/231"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/250"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/96/343/264/264"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/96/343/264/278"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/112/343/0"), (some "357/142/9/319/138/325"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/112/343/138"), (some "357/142/9/319/138/325"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/112/343/204"), (some "357/142/9/319/138/325"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/112/343/231"), (some "357/142/9/319/138/325"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/112/343/250"), (some "357/142/9/319/138/325"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/125/344/0"), (some "357/142/313/319/138/323"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/125/344/138"), (some "357/142/313/319/138/323"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/125/344/204"), (some "357/142/313/319/138/323"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/264"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/168/343/0"), (some "357/143/76/319/204/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/168/343/138"), (some "357/143/76/319/204/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/204"), (some "357/143/76/319/204/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/231"), (some "357/143/76/319/204/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/250"), (some "357/143/76/319/204/325"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/0"), (some "357/143/76/319/204/326"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/138"), (some "357/143/76/319/204/326"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/204"), (some "357/143/76/319/204/326"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/231"), (some "357/143/76/319/204/326"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/183/343/287/204/321"), none, (some ⟨2021, 11, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/306"), (some "357/142/9/319/138/326/328"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/1"), (some "357/142/9/319/138/326/328"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/14"), (some "357/142/9/319/138/326/328"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/183/343/30"), (some "357/142/9/319/138/326/328"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/264"), (some "357/142/9/319/138/326/329"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/283"), (some "357/142/9/319/138/326/330"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/285"), (some "357/142/9/319/138/326/330"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/287"), (some "357/142/9/319/138/326/331"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/296"), (some "357/142/9/319/138/326/358"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/10"), (some "357/142/9/319/138/326/359"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/266"), (some "357/141/134/319/204/321"), (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/0"), (some "357/141/103/319/204/0/321"), (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/138"), (some "357/141/103/319/204/0/321"), (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/204"), (some "357/141/103/319/204/0/321"), (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/271/250"), (some "357/141/103/319/204/0/321"), (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/186/344/0"), (some "357/142/9/319/138/327"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/250"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/313/306/321"), (some "357/141/167/319/138"), (some ⟨2010, 9, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/82/350/0"), (some "357/141/101/319/138"), (some ⟨2010, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2010, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "356/141/82/350/138"), (some "357/141/101/319/138"), (some ⟨2010, 7, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2010, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/43"), (some "340/152/49/319/138"), (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/96/350/43"), (some "357/152/268/319/138"), (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/96/350/0"), (some "357/142/235/319/138/318"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/138"), (some "357/142/235/319/138/321"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/204"), (some "357/142/235/319/138/321"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/231"), (some "357/142/235/319/138/321"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/250"), (some "357/142/235/319/138/321"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities14, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/96/350/264/0"), (some "357/142/235/319/138/322"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/264/138"), (some "357/142/235/319/138/323"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/96/350/264/204"), (some "357/142/235/319/138/324"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/264/231"), (some "357/142/235/319/138/324"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/278"), (some "357/142/235/319/138/325"), (some ⟨2011, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2011, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/177"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities19, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/177"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/181"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities19, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/181"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/183"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities19, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/183"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/186"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities19, .remainderStartAgrees, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
