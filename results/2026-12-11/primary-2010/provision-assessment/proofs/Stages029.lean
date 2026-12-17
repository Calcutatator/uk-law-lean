import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"340/142/171/319/138", ⟨2011, 6, 19, by decide +kernel⟩, ⟨["339/141/30/350/204"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"340/141/215/319/138/138/318", ⟨2010, 9, 23, by decide +kernel⟩, ⟨["339/141/43/350/1"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"340/141/220/319/138/0/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["339/141/43/350/14/0", "339/141/43/350/14/204"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"340/141/220/319/138/138/318", ⟨2010, 11, 1, by decide +kernel⟩, ⟨["339/141/43/350/14/138", "339/141/43/350/14/231", "339/141/43/350/14/264"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"340/142/239/319/138/318", ⟨2011, 12, 16, by decide +kernel⟩, ⟨["339/141/43/350/14/250"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"340/141/220/319/138/0/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["339/141/43/350/30/0"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"340/141/220/319/138/138/321", ⟨2010, 11, 1, by decide +kernel⟩, ⟨["339/141/43/350/30/138", "339/141/43/350/30/204"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"340/141/220/319/138/0/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["339/141/43/350/30/231"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"340/141/220/319/138/138/322", ⟨2010, 11, 1, by decide +kernel⟩, ⟨["339/141/43/350/30/231"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"340/142/239/319/138/321", ⟨2011, 12, 16, by decide +kernel⟩, ⟨["339/141/43/350/30/250/318", "339/141/43/350/30/250/321"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"340/141/215/319/138/0/318", ⟨2010, 9, 23, by decide +kernel⟩, ⟨["339/141/43/350/43"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"340/141/215/319/138/0/321", ⟨2010, 10, 15, by decide +kernel⟩, ⟨["339/141/43/350/43"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"340/141/215/319/138/0/322", ⟨2011, 4, 11, by decide +kernel⟩, ⟨["339/141/43/350/43"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"340/141/215/319/138/138/321", ⟨2010, 9, 23, by decide +kernel⟩, ⟨["339/141/43/350/160"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"340/142/162/319/138/318", ⟨2011, 6, 20, by decide +kernel⟩, ⟨["339/141/43/350/183/0"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"340/142/162/319/138/321", ⟨2011, 6, 20, by decide +kernel⟩, ⟨["339/141/43/350/183/138"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"340/142/162/319/138/322", ⟨2011, 6, 20, by decide +kernel⟩, ⟨["339/141/43/350/183/138"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities18 : List StartAuthority := [⟨"340/143/237/319/138/318", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["339/141/43/350/210"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities19 : List StartAuthority := [⟨"340/143/237/319/138/321", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["339/141/43/350/213/0", "339/141/43/350/213/138"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"340/141/215/319/138/138/323", ⟨2010, 9, 23, by decide +kernel⟩, ⟨["339/141/43/350/219/0"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"340/141/215/319/138/138/322", ⟨2010, 9, 23, by decide +kernel⟩, ⟨["339/141/43/349/231/344/204"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"340/142/43/319/138", ⟨2011, 6, 30, by decide +kernel⟩, ⟨["339/141/82/350/0", "339/141/82/350/138", "339/141/82/350/204", "339/141/82/350/231", "339/141/82/350/264", "339/141/82/349"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities23 : List StartAuthority := [⟨"340/143/184/319/138", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["339/141/138/350/0", "339/141/138/350/138", "339/141/138/350/204", "339/141/138/350/231", "339/141/138/350/250", "339/141/138/350/264", "339/141/138/350/278", "339/141/138/350/293", "339/141/138/350/306", "339/141/138/350/1", "339/141/138/350/14", "339/141/138/350/30", "339/141/138/350/43", "339/141/138/350/55", "339/141/138/350/68", "339/141/138/350/82", "339/141/138/350/96", "339/141/138/350/112", "339/141/138/350/125", "339/141/138/350/139", "339/141/138/350/160", "339/141/138/350/168", "339/141/138/350/173", "339/141/138/350/177", "339/141/138/350/181", "339/141/138/350/183", "339/141/138/350/186", "339/141/138/350/190", "339/141/138/350/198", "339/141/138/350/205", "339/141/138/350/210", "339/141/138/350/213", "339/141/138/350/216", "339/141/138/350/219", "339/141/138/350/222", "339/141/138/350/225", "339/141/138/350/227", "339/141/138/350/228", "339/141/138/350/230", "339/141/138/350/232", "339/141/138/350/234", "339/141/138/350/236", "339/141/138/350/238", "339/141/138/350/240", "339/141/138/350/243", "339/141/138/350/244", "339/141/138/350/245", "339/141/138/350/248", "339/141/138/350/249", "339/141/138/350/251", "339/141/138/350/252", "339/141/138/350/253", "339/141/138/350/254", "339/141/138/350/256", "339/141/138/350/259", "339/141/138/350/263", "339/141/138/349/0", "339/141/138/349/138", "339/141/138/349/204", "339/141/138/349/231"], []⟩, (some [.northernIreland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/1/350/14"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/30"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/43"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/55"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/213"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/216"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/219"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/228/0"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/228/138"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/228/204"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/0/343/0"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/0/343/138"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/1/349/0/343/204"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/0/343/231"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/0/343/250"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/138"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/68"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/82"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/96"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/112"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/125"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/139"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/168"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/173"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/1/350/177"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/181"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/183"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/186"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/190"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/198"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/205"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/228/204"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/138"), none, (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/210"), none, (some ⟨2013, 3, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/228/204"), none, (some ⟨2013, 3, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/349/138"), none, (some ⟨2013, 3, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/30/350/204"), (some "340/142/171/319/138"), (some ⟨2011, 6, 19, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/1"), (some "340/141/215/319/138/138/318"), (some ⟨2010, 9, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 9, 23, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/0"), (some "340/141/220/319/138/0/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/204"), (some "340/141/220/319/138/0/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/138"), (some "340/141/220/319/138/138/318"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/231"), (some "340/141/220/319/138/138/318"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/264"), (some "340/141/220/319/138/138/318"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/14/250"), (some "340/142/239/319/138/318"), (some ⟨2011, 12, 16, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/30/0"), (some "340/141/220/319/138/0/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/30/138"), (some "340/141/220/319/138/138/321"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/30/204"), (some "340/141/220/319/138/138/321"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/30/231"), (some "340/141/220/319/138/0/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/43/350/30/231"), (some "340/141/220/319/138/138/322"), (some ⟨2010, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/43/350/30/250/318"), (some "340/142/239/319/138/321"), (some ⟨2011, 12, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 12, 16, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/30/250/321"), (some "340/142/239/319/138/321"), (some ⟨2011, 12, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 12, 16, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/43"), (some "340/141/215/319/138/0/318"), (some ⟨2010, 9, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/43"), (some "340/141/215/319/138/0/321"), (some ⟨2010, 10, 15, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/43"), (some "340/141/215/319/138/0/322"), (some ⟨2011, 4, 11, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/160"), (some "340/141/215/319/138/138/321"), (some ⟨2010, 9, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2010, 9, 23, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/183/0"), (some "340/142/162/319/138/318"), (some ⟨2011, 6, 20, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/183/138"), (some "340/142/162/319/138/321"), (some ⟨2011, 6, 20, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/183/138"), (some "340/142/162/319/138/322"), (some ⟨2011, 6, 20, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/210"), (some "340/143/237/319/138/318"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1),
  (⟨(some "339/141/43/350/213/0"), (some "340/143/237/319/138/321"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/43/350/213/138"), (some "340/143/237/319/138/321"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/350/219/0"), (some "340/141/215/319/138/138/323"), (some ⟨2010, 9, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "339/141/43/349/231/344/204"), (some "340/141/215/319/138/138/322"), (some ⟨2010, 9, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "339/141/55/350/264"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/350/293/0"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/350/293/138"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/0"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/138/343/204"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/138/343/231"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/138/343/250"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/138/343/264/0"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/55/349/138/343/264/138"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/55/349/204"), none, (some ⟨2017, 9, 4, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/82/350/0"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/350/138"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/350/204"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/350/231"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/350/264"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/0"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/138"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/204"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/231"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/250"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/82/349/343/264"), (some "340/142/43/319/138"), (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/0"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/0"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/138"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/204"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/231"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/231"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/250"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/264"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/278"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/278"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/293"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/293"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
