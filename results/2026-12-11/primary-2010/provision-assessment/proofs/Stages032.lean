import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"340/141/3/319/138", ⟨2010, 4, 6, by decide +kernel⟩, ⟨["339/141/231/350/0", "339/141/231/350/204", "339/141/231/349/0", "339/141/231/349/138", "339/141/231/349/204"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"340/142/172/319/138", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["339/141/278/350/0", "339/141/278/350/138", "339/141/278/350/204/0", "339/141/278/350/204/138", "339/141/278/350/204/204", "339/141/278/350/204/231", "339/141/278/350/204/250", "339/141/278/350/204/264", "339/141/278/350/231", "339/141/278/350/250", "339/141/278/350/264", "339/141/278/350/278", "339/141/278/350/293"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"340/141/182/319/138", ⟨2010, 7, 31, by decide +kernel⟩, ⟨["339/141/306/350/0", "339/141/306/350/138", "339/141/306/350/204", "339/141/306/350/231", "339/141/306/350/264", "339/141/306/350/278", "339/141/306/350/293", "339/141/306/350/306", "339/141/306/350/1", "339/141/306/350/14", "339/141/306/350/30", "339/141/306/350/43", "339/141/306/350/55", "339/141/306/350/68", "339/141/306/350/82", "339/141/306/350/96"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"340/141/182/319/204", ⟨2010, 12, 1, by decide +kernel⟩, ⟨["339/141/306/350/250"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities4 : List StartAuthority := []
private def authorities5 : List StartAuthority := [⟨"357/147/257/319/138", ⟨2016, 8, 1, by decide +kernel⟩, ⟨["356/141/1"], ["356/141/1/350/204"]⟩, (some [.england, .wales, .northernIreland]), .remainder⟩,
  ⟨"357/147/257/319/138", ⟨2016, 8, 1, by decide +kernel⟩, ⟨["356/141/1"], ["356/141/1/350/138", "356/141/1/349/0/343/204", "356/141/1/349/0/343/231"]⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/231/349/138/343/250"), (some "340/141/3/319/138"), (some ⟨2010, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/231/349/138/343/264"), (some "340/141/3/319/138"), (some ⟨2010, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/231/349/204"), (some "340/141/3/319/138"), (some ⟨2010, 4, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/0"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/138"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/204"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "339/141/278/350/231"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/250"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/264"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/278"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/278/350/293"), (some "340/142/172/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/306/350/0"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/306/350/138"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/204"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/231"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/250"), (some "340/141/182/319/204"), (some ⟨2010, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2010, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/264"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/278"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/293"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/306"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/1"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/14"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/30"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/43"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/306/350/55"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/68"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/82"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "339/141/306/350/96"), (some "340/141/182/319/138"), (some ⟨2010, 7, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "355/141/0/350/0"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/138"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/204"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/231"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/250"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/264"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/278"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/306"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "355/141/0/350/1/0"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/1/204"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/1/138"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/14"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/30"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/350/43"), none, (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/0"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/138"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/204"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/231"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/250"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/264"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "355/141/0/349/0/343/278"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/293"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/306"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/0/343/1"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/0/349/138"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/138/350/138"), (some "354/141/264/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/138/350/231"), (some "354/141/204/319/138"), (some ⟨2010, 6, 11, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/138/350/0"), (some "354/141/0/319/138"), (some ⟨2010, 6, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/138/350/204"), (some "354/141/0/319/138"), (some ⟨2010, 6, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/204/350/0"), (some "354/141/278/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "355/141/204/350/138"), (some "354/141/278/319/138"), (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/1/350/0"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/1/350/138"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/204"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/231"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/250"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/264"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/278"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/293"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/306"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/1"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/14"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/30"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/43"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/1/350/55"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/68"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/82"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/96"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/112"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/139"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/350/160"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/0"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/138"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/204"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/231"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/250"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/1/349/0/343/264"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/0/343/278"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/138/343/0"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/138/343/138"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/138/343/204"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/138/343/231"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/138/343/250"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/204/343/0"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/204/343/138"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/204/343/204"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/204/343/231"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/1/349/204/343/250"), (some "357/147/257/319/138"), (some ⟨2016, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
