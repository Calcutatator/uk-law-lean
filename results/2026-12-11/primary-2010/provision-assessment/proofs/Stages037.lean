import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/175/319/138/264/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/1", "356/141/68/349/14"], ["356/141/68/349/14/343/231/231"]⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/175/319/138/264/327", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/30"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/175/319/138/264/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/43/343/0", "356/141/68/349/43/343/204", "356/141/68/349/43/343/231", "356/141/68/349/43/343/264", "356/141/68/349/43/343/278", "356/141/68/349/43/343/293", "356/141/68/349/43/343/306"], []⟩, (some [.england, .wales, .scotland]), .whole⟩,
  ⟨"357/141/175/319/138/264/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/43/343/138", "356/141/68/349/43/343/250"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/175/319/138/264/333", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/55"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/175/319/138/278/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/68"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/175/319/138/278/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/82"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/175/319/138/306/334/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/96/343/0", "356/141/68/349/96/343/138", "356/141/68/349/96/343/204", "356/141/68/349/96/343/231", "356/141/68/349/96/343/250", "356/141/68/349/96/343/264"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/175/319/138/306/334/329", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/96/343/278", "356/141/68/349/96/343/293", "356/141/68/349/96/343/306", "356/141/68/349/96/343/1", "356/141/68/349/96/343/14", "356/141/68/349/96/343/30"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/175/319/138/306/334/330", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/96/343/43", "356/141/68/349/96/343/55"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/175/319/204/323", ⟨2011, 3, 18, by decide +kernel⟩, ⟨["356/141/68/349/96/343/278", "356/141/68/349/96/343/293", "356/141/68/349/96/343/306", "356/141/68/349/96/343/1", "356/141/68/349/96/343/14", "356/141/68/349/96/343/30"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/175/319/138/43/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/160"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/175/319/138/55/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/168"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/175/319/138/55/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/173"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"357/141/175/319/138/68/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/181"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities14 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/1/343/204"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/1/343/231"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/1/343/250"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/1/343/264"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/0"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/138"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/204"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/231"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/250"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/264"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/278"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/14/343/293"), (some "357/141/175/319/138/264/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/30/343/0"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/138"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/204"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/231"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/250"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/264"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/30/343/278"), (some "357/141/175/319/138/264/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/0"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/138"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/204"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/231"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/250"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/43/343/264"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/278"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/293"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/43/343/306"), (some "357/141/175/319/138/264/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/55/343/0"), (some "357/141/175/319/138/264/333"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/55/343/138"), (some "357/141/175/319/138/264/333"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/68/343/0"), (some "357/141/175/319/138/278/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/68/343/138"), (some "357/141/175/319/138/278/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/82/343/0"), (some "357/141/175/319/138/278/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/82/343/138"), (some "357/141/175/319/138/278/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/0"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/138"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/96/343/204"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/231"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/250"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/0"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/138"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/204"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/231"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/250"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/264"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/278"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/293"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/264/306"), (some "357/141/175/319/138/306/334/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/96/343/278"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/278"), (some "357/141/175/319/138/306/334/329"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/293"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/306"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/1"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/1"), (some "357/141/175/319/138/306/334/329"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/14"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/30"), (some "357/141/175/319/138/306/334/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/43"), (some "357/141/175/319/138/306/334/330"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/55"), (some "357/141/175/319/138/306/334/330"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/278"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/293"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/96/343/306"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/1"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/14"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/96/343/30"), (some "357/141/175/319/204/323"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/0"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/138"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/204"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/231"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/250"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/264"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/160/343/278"), (some "357/141/175/319/138/43/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/0"), (some "357/141/175/319/138/55/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/168/343/138"), (some "357/141/175/319/138/55/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/204"), (some "357/141/175/319/138/55/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/231"), (some "357/141/175/319/138/55/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/168/343/250"), (some "357/141/175/319/138/55/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/0"), (some "357/141/175/319/138/55/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/138"), (some "357/141/175/319/138/55/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/204"), (some "357/141/175/319/138/55/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/173/343/231"), (some "357/141/175/319/138/55/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/0"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/138"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/204"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/231"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/181/343/250"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/264"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/181/343/278"), (some "357/141/175/319/138/68/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/183/343/0"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/138"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/204"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/231"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/250"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/264"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/278"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/293"), (some "357/141/175/319/138/68/324/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/183/343/43"), (some "357/141/175/319/138/68/324/329"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
