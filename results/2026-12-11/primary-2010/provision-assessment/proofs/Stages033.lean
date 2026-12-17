import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/147/257/319/138", ⟨2016, 8, 1, by decide +kernel⟩, ⟨["356/141/1"], ["356/141/1/350/204"]⟩, (some [.england, .wales, .northernIreland]), .remainder⟩,
  ⟨"357/147/257/319/138", ⟨2016, 8, 1, by decide +kernel⟩, ⟨["356/141/1"], ["356/141/1/350/138", "356/141/1/349/0/343/204", "356/141/1/349/0/343/231"]⟩, (some [.scotland]), .remainder⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"357/142/315/319/138/0", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/43/349/1/343/0", "356/141/43/349/1/343/138", "356/141/43/349/1/343/204", "356/141/43/349/1/343/231", "356/141/43/349/1/343/250", "356/141/43/349/1/343/264", "356/141/43/349/1/343/278", "356/141/43/349/1/343/293", "356/141/43/349/1/343/306"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/142/315/319/138/138", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/43/349/1/343/1", "356/141/43/349/1/343/14", "356/141/43/349/1/343/30", "356/141/43/349/1/343/43", "356/141/43/349/1/343/55"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/208/319/138", ⟨2011, 1, 1, by decide +kernel⟩, ⟨["356/141/43/349/96"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/175/319/138/138/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/231", "356/141/68/350/250"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/175/319/138/138/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/264"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/175/319/138/138/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/278", "356/141/68/350/293", "356/141/68/350/306", "356/141/68/350/1", "356/141/68/350/14", "356/141/68/350/30", "356/141/68/350/43"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/175/319/138/138/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/68", "356/141/68/350/82", "356/141/68/350/96", "356/141/68/350/112", "356/141/68/350/125", "356/141/68/350/139", "356/141/68/350/160"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/175/319/138/138/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/168"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/175/319/138/138/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/173", "356/141/68/350/177", "356/141/68/350/181", "356/141/68/350/183", "356/141/68/350/186"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/175/319/138/204", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/190", "356/141/68/350/198", "356/141/68/350/205", "356/141/68/350/210", "356/141/68/349/138", "356/141/68/349/204"], ["356/141/68/349/204/343/96/250/323"]⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/175/319/138/231/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/213", "356/141/68/350/216", "356/141/68/350/219", "356/141/68/350/222"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"357/141/175/319/138/231/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/225/0/318", "356/141/68/350/225/0/321", "356/141/68/350/225/0/322", "356/141/68/350/225/138", "356/141/68/350/225/204", "356/141/68/350/225/231", "356/141/68/350/225/278", "356/141/68/350/225/293"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/141/175/319/138/231/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/228/0", "356/141/68/350/228/138", "356/141/68/350/228/204", "356/141/68/350/228/231", "356/141/68/350/228/250", "356/141/68/350/228/264", "356/141/68/350/228/278", "356/141/68/350/228/306"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/141/175/319/138/231/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/228/293"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"357/141/175/319/138/250/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/230", "356/141/68/350/232", "356/141/68/350/234", "356/141/68/350/236", "356/141/68/350/238", "356/141/68/350/240", "356/141/68/350/243", "356/141/68/350/244", "356/141/68/350/245", "356/141/68/350/248", "356/141/68/350/249", "356/141/68/350/251", "356/141/68/350/252", "356/141/68/350/253", "356/141/68/350/254", "356/141/68/350/255", "356/141/68/350/256", "356/141/68/350/259", "356/141/68/350/260", "356/141/68/350/261", "356/141/68/350/263", "356/141/68/350/265"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/1/349/231"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/264/343/293"), (some "357/143/284/319/204"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/306"), (some "357/143/284/319/231"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/1"), (some "357/143/284/319/250"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/14"), (some "357/143/284/319/264"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/30"), (some "357/143/284/319/278"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/43/138"), (some "357/143/284/319/293"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/43/204"), (some "357/143/284/319/306"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/43/231"), (some "357/143/284/319/306"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/43/250"), (some "357/143/284/319/306"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/68/138"), (some "357/143/284/319/1"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/68/204"), (some "357/143/284/319/14"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/43/349/264/343/82"), (some "357/143/284/319/30"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/96"), (some "357/143/284/319/43"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/125"), (some "357/143/284/319/55"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/139"), (some "357/143/284/319/55"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨none, (some "357/143/284/319/68/0"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .targetUnresolved, [], 1),
  (⟨(some "356/141/43/349/264/343/168"), (some "357/143/284/319/82"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨none, (some "357/143/284/319/96"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .targetUnresolved, [], 1),
  (⟨(some "356/141/43/349/264/343/173/264"), (some "357/143/284/319/112"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/177"), (some "357/143/284/319/125"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/183"), (some "357/143/284/319/139"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/264/343/186"), (some "357/143/284/319/160"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/43/349/264/343/190"), (some "357/143/284/319/168"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/43/349/1/343/0"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/138"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/204"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/231"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/250"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/264"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/278"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/293"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/306"), (some "357/142/315/319/138/0"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/1"), (some "357/142/315/319/138/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/14"), (some "357/142/315/319/138/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/43/349/1/343/30"), (some "357/142/315/319/138/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/43"), (some "357/142/315/319/138/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/1/343/55"), (some "357/142/315/319/138/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/138"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/204"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/231"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/250"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/264"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/278"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/293"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/306"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/43/349/96/343/1"), (some "357/141/208/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/231"), (some "357/141/175/319/138/138/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/250"), (some "357/141/175/319/138/138/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/0"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/138"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/204"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/231"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/250"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/264"), (some "357/141/175/319/138/138/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/278"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/293"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/306"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/1"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/14"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/30"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/43"), (some "357/141/175/319/138/138/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/68"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/82"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/96"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/112"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/125"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/139"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/160"), (some "357/141/175/319/138/138/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/168"), (some "357/141/175/319/138/138/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/173"), (some "357/141/175/319/138/138/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/177"), (some "357/141/175/319/138/138/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/181"), (some "357/141/175/319/138/138/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/183"), (some "357/141/175/319/138/138/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/186"), (some "357/141/175/319/138/138/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/190"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/198"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/205"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/210"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/213"), (some "357/141/175/319/138/231/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/216"), (some "357/141/175/319/138/231/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/219"), (some "357/141/175/319/138/231/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/222"), (some "357/141/175/319/138/231/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "357/141/175/319/138/231/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .targetUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/231/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/228/293"), (some "357/141/175/319/138/231/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/230"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/232"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/234"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/236"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/238"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/240"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/243"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/244"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/245"), (some "357/141/175/319/138/250/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
