import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"340/143/184/319/138", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["339/141/138/350/0", "339/141/138/350/138", "339/141/138/350/204", "339/141/138/350/231", "339/141/138/350/250", "339/141/138/350/264", "339/141/138/350/278", "339/141/138/350/293", "339/141/138/350/306", "339/141/138/350/1", "339/141/138/350/14", "339/141/138/350/30", "339/141/138/350/43", "339/141/138/350/55", "339/141/138/350/68", "339/141/138/350/82", "339/141/138/350/96", "339/141/138/350/112", "339/141/138/350/125", "339/141/138/350/139", "339/141/138/350/160", "339/141/138/350/168", "339/141/138/350/173", "339/141/138/350/177", "339/141/138/350/181", "339/141/138/350/183", "339/141/138/350/186", "339/141/138/350/190", "339/141/138/350/198", "339/141/138/350/205", "339/141/138/350/210", "339/141/138/350/213", "339/141/138/350/216", "339/141/138/350/219", "339/141/138/350/222", "339/141/138/350/225", "339/141/138/350/227", "339/141/138/350/228", "339/141/138/350/230", "339/141/138/350/232", "339/141/138/350/234", "339/141/138/350/236", "339/141/138/350/238", "339/141/138/350/240", "339/141/138/350/243", "339/141/138/350/244", "339/141/138/350/245", "339/141/138/350/248", "339/141/138/350/249", "339/141/138/350/251", "339/141/138/350/252", "339/141/138/350/253", "339/141/138/350/254", "339/141/138/350/256", "339/141/138/350/259", "339/141/138/350/263", "339/141/138/349/0", "339/141/138/349/138", "339/141/138/349/204", "339/141/138/349/231"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/306"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/306"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/1"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/1"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/14"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/14"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/30"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/30"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/43"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/43"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/55"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/68"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/82"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/82"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/96"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/96"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/112"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/112"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/125"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/139"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/139"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/160"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/168"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/173"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/177"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/181"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/183"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/186"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/186"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/190"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/190"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/198"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/205"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/205"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/210"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/210"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/213"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/213"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/216"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/219"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/219"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/222"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/225"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/227"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/228"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/230"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/232"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/234"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/236"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/238"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/240"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/240"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/243"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/244"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/245"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/245"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/248"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/248"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/249"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/249"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/350/251"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/252"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/253"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/253"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/254"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/254"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/350/256"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/259"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/350/263"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/0/343/0"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/0/343/138"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/0/343/204"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/349/0/343/231"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/0/343/0"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/349/0/343/138"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/349/0/343/204"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/349/0/343/231"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/349/138/343/0"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/138"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/204"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/231"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/250"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/264"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/278"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/138/349/138/343/293"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/306"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/1"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/14"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/30"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/43"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/55"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/68"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/82"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/96"), (some "340/143/184/319/138"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "339/141/138/349/138/343/0"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/138/349/138/343/138"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
