import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"357/155/226/319/138/318", ⟨2024, 3, 15, by decide +kernel⟩, ⟨["356/141/198/350/219"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"357/155/222/319/138/318", ⟨2024, 1, 12, by decide +kernel⟩, ⟨["356/141/198/350/219"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"357/155/226/319/138/321", ⟨2024, 3, 15, by decide +kernel⟩, ⟨["356/141/198/349/250/343/264"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"357/155/222/319/138/321", ⟨2024, 1, 12, by decide +kernel⟩, ⟨["356/141/198/349/250/343/204", "356/141/198/349/250/343/250"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/21/319/138", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["356/141/213/350/30/231"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/153/40/347/138/138/322", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["356/141/216/349/306/343/0", "356/141/216/349/306/343/250"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/153/40/347/138/138/323", ⟨2023, 1, 1, by decide +kernel⟩, ⟨["356/141/216/349/306/343/231", "356/141/216/349/306/343/30"], []⟩, none, .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/176/319/138/318", ⟨2011, 10, 6, by decide +kernel⟩, ⟨["356/141/216/349/1/343/0", "356/141/216/349/1/343/250", "356/141/216/349/1/343/264", "356/141/216/349/1/343/1"], []⟩, none, .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"357/142/280/319/138", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/216/349/1/343/0", "356/141/216/349/1/343/231", "356/141/216/349/1/343/1"], []⟩, none, .qualified⟩,
  ⟨"357/142/280/319/138", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/216/349/1/343/0", "356/141/216/349/1/343/231", "356/141/216/349/1/343/1"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/250/343/204"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/250/343/250"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/250/343/264"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/219"), (some "357/155/226/319/138/318"), (some ⟨2024, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/219"), (some "357/155/222/319/138/318"), (some ⟨2024, 1, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/250/343/264"), (some "357/155/226/319/138/321"), (some ⟨2024, 3, 15, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/198/349/250/343/204"), (some "357/155/222/319/138/321"), (some ⟨2024, 1, 12, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/198/349/250/343/250"), (some "357/155/222/319/138/321"), (some ⟨2024, 1, 12, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/213/350/0"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/138/0"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/138/138"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/138/204"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/213/350/138/231"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/138/250"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/138/264"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/204"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/231"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/250"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/264"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/278"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/293"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/306"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/1"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/14"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/213/350/30/0"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/30/138"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/30/204"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/30/231"), (some "357/142/21/319/138"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/213/350/30/231"), none, (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/43"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/55"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/55"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/350/55"), none, (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/0"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/138"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/204"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/213/349/0/343/231"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/250"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/264"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/278"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/293"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/306"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/1"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/14"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/0/343/30"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/0"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/138"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/204"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/213/349/138/343/231"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/250"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/264"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/278"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/293"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/306"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/14"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/30"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/43"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/55"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/68"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/82"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/213/349/138/343/96"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/112"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/125"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/139"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/160"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/168"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/173"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/177"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/181"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/183"), none, (some ⟨2010, 7, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/1"), none, (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/213/349/138/343/1"), none, (some ⟨2011, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/216/349/306/343/0"), (some "357/153/40/347/138/138/322"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/306/343/250"), (some "357/153/40/347/138/138/322"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/306/343/231"), (some "357/153/40/347/138/138/323"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/306/343/30"), (some "357/153/40/347/138/138/323"), (some ⟨2023, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/0"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/138"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/204"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/231"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/250"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/264"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/278"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/293"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/216/349/1/343/306"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/1"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/14"), (some "356/150/0/350/274/138"), (some ⟨2019, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/216/349/1/343/0"), (some "357/142/176/319/138/318"), (some ⟨2011, 10, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/250"), (some "357/142/176/319/138/318"), (some ⟨2011, 10, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/264"), (some "357/142/176/319/138/318"), (some ⟨2011, 10, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/1"), (some "357/142/176/319/138/318"), (some ⟨2011, 10, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/0"), (some "357/142/280/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/0"), (some "357/142/280/319/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/231"), (some "357/142/280/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/231"), (some "357/142/280/319/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/1/343/1"), (some "357/142/280/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
