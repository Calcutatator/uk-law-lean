import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/175/319/138/204", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/190", "356/141/68/350/198", "356/141/68/350/205", "356/141/68/350/210", "356/141/68/349/138", "356/141/68/349/204"], ["356/141/68/349/204/343/96/250/323"]⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/175/319/138/231/324/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/231/343/0", "356/141/68/349/231/343/138", "356/141/68/349/231/343/204", "356/141/68/349/231/343/231"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/175/319/138/231/324/329", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/231/343/293"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/175/319/138/231/324/330", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/231/343/306"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/175/319/138/231/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/250"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/175/319/138/250/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/264"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/175/319/138/250/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/278"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/175/319/138/250/327", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/293"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/175/319/138/250/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/306"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/175/319/138/264/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/1", "356/141/68/349/14"], ["356/141/68/349/14/343/231/231"]⟩, (some [.england, .wales, .scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/138"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/204"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/231"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/250"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/264"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/278"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/293"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/306"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/1"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/14"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/30"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/43"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/55"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/68"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/82"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/96"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/112"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/125"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/139"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/160"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/168"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/173"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/177"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/181"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/183"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/186"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/190"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/198"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/205"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/210"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/213"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/216"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/219"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/222"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/0"), (some "357/141/175/319/138/231/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/138"), (some "357/141/175/319/138/231/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/231/343/204"), (some "357/141/175/319/138/231/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/231"), (some "357/141/175/319/138/231/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/293"), (some "357/141/175/319/138/231/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/231/343/306"), (some "357/141/175/319/138/231/324/330"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/250/343/0"), (some "357/141/175/319/138/231/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/250/343/138"), (some "357/141/175/319/138/231/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/250/343/204"), (some "357/141/175/319/138/231/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/250/343/231"), (some "357/141/175/319/138/231/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/250/343/250"), (some "357/141/175/319/138/231/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/264/343/0"), (some "357/141/175/319/138/250/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/264/343/138"), (some "357/141/175/319/138/250/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/264/343/204"), (some "357/141/175/319/138/250/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/278/343/0"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/278/343/138"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/278/343/204"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/278/343/231"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/278/343/250"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/278/343/264"), (some "357/141/175/319/138/250/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/0"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/138"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/204"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/231"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/250"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/264"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/293/343/278"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/293"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/306"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/1"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/14"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/30"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/43"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/55"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/68"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/82"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/96"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/112"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/293/343/125"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/293/343/139"), (some "357/141/175/319/138/250/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/0"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/138"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/204"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/231"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/250"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/264"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/278"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/293"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/306"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/1"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/306/343/14"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/30"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/43"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/55"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/68"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/82"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/96"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/112"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/125"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/306/343/139"), (some "357/141/175/319/138/250/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/1/343/0"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/1/343/138"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
