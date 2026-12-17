import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/175/319/138/306/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/27", "356/141/68/350/28", "356/141/68/350/31", "356/141/68/350/32", "356/141/68/350/33", "356/141/68/350/34", "356/141/68/350/35", "356/141/68/350/36", "356/141/68/350/37", "356/141/68/350/38", "356/141/68/350/41", "356/141/68/350/42", "356/141/68/350/44", "356/141/68/350/45", "356/141/68/350/46", "356/141/68/350/47", "356/141/68/350/48", "356/141/68/350/49"], ["356/141/68/350/46/250/321", "356/141/68/350/48/264/321", "356/141/68/350/49/264"]⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/175/319/138/306/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/50/0", "356/141/68/350/50/138", "356/141/68/350/50/204", "356/141/68/350/50/231", "356/141/68/350/50/250", "356/141/68/350/50/264/318", "356/141/68/350/50/264/321", "356/141/68/350/50/264/322", "356/141/68/350/50/264/323", "356/141/68/350/50/264/324"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/175/319/204/322", ⟨2011, 3, 18, by decide +kernel⟩, ⟨["356/141/68/350/50/264/325"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/175/319/138/306/327", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/51"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/175/319/138/306/328", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/52"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/175/319/138/306/333", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/53", "356/141/68/350/56", "356/141/68/350/57"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/175/319/138/1/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/59", "356/141/68/350/60", "356/141/68/350/61", "356/141/68/350/62", "356/141/68/350/63"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/175/319/138/1/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/65"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/175/319/138/1/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/66"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/175/319/138/14/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/79"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/175/319/138/14/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/80/204"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/175/319/138/30/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/85"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/175/319/138/30/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/90"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"357/141/175/319/138/30/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/92"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/141/175/319/138/30/323", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/93/0", "356/141/68/350/93/138", "356/141/68/350/93/204", "356/141/68/350/93/231", "356/141/68/350/93/250", "356/141/68/350/93/278"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"357/141/175/319/138/30/324", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/93/264"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/141/175/319/138/30/325", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/94", "356/141/68/350/95", "356/141/68/350/97", "356/141/68/350/99", "356/141/68/350/100", "356/141/68/350/102", "356/141/68/350/104", "356/141/68/350/105", "356/141/68/350/106", "356/141/68/350/108", "356/141/68/350/110", "356/141/68/350/111", "356/141/68/350/113", "356/141/68/350/114", "356/141/68/350/116", "356/141/68/350/117", "356/141/68/350/118", "356/141/68/350/120"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"357/141/175/319/138/30/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/122", "356/141/68/350/123"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"357/141/175/319/138/43/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/124"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"357/141/175/319/138/43/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/126"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"357/141/175/319/138/55/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/127"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"357/141/175/319/138/55/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/128", "356/141/68/350/129", "356/141/68/350/131", "356/141/68/350/132"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities22 : List StartAuthority := [⟨"357/141/175/319/138/55/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/133"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities23 : List StartAuthority := [⟨"357/141/175/319/138/68/318", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/159"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"357/141/175/319/138/68/321", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/161/0"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"357/141/175/319/138/68/322", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/161/138"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"357/141/175/319/138/138/326", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/0"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities27 : List StartAuthority := [⟨"357/141/175/319/138/204", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/190", "356/141/68/350/198", "356/141/68/350/205", "356/141/68/350/210", "356/141/68/349/138", "356/141/68/349/204"], ["356/141/68/349/204/343/96/250/323"]⟩, (some [.england, .wales, .scotland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/27"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/28"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/31"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/32"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/33"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/34"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/35"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/36"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/37"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/38"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/41"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/42"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/44"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/45"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/46"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/47"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/48"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/49"), (some "357/141/175/319/138/306/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/306/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/50/264/325"), (some "357/141/175/319/204/322"), (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/51"), (some "357/141/175/319/138/306/327"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/306/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/52/204"), (some "357/141/175/319/138/306/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/52/231"), (some "357/141/175/319/138/306/328"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/53"), (some "357/141/175/319/138/306/333"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/56"), (some "357/141/175/319/138/306/333"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/57"), (some "357/141/175/319/138/306/333"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/59"), (some "357/141/175/319/138/1/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/60"), (some "357/141/175/319/138/1/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/61"), (some "357/141/175/319/138/1/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/62"), (some "357/141/175/319/138/1/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/63"), (some "357/141/175/319/138/1/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/65/0"), (some "357/141/175/319/138/1/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/65/138"), (some "357/141/175/319/138/1/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/65/204"), (some "357/141/175/319/138/1/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/65/231"), (some "357/141/175/319/138/1/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/66"), (some "357/141/175/319/138/1/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/79"), (some "357/141/175/319/138/14/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/80/204"), (some "357/141/175/319/138/14/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/85"), (some "357/141/175/319/138/30/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/90"), (some "357/141/175/319/138/30/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/92"), (some "357/141/175/319/138/30/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨none, (some "357/141/175/319/138/30/323"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities14, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/93/264"), (some "357/141/175/319/138/30/324"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/94"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/95"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/97"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/99"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/100"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/102"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/104"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/105"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/106"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/108"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/110"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/111"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/113"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/114"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/116"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/117"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/118"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/120"), (some "357/141/175/319/138/30/325"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/122"), (some "357/141/175/319/138/30/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/123"), (some "357/141/175/319/138/30/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/124"), (some "357/141/175/319/138/43/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/126"), (some "357/141/175/319/138/43/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/127"), (some "357/141/175/319/138/55/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/128"), (some "357/141/175/319/138/55/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/129"), (some "357/141/175/319/138/55/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/131"), (some "357/141/175/319/138/55/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/132"), (some "357/141/175/319/138/55/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/133"), (some "357/141/175/319/138/55/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/159"), (some "357/141/175/319/138/68/318"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/161/0"), (some "357/141/175/319/138/68/321"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/161/138"), (some "357/141/175/319/138/68/322"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/0"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/138"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/204"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/231"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/250"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/264"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/278"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/293"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/306"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/0/343/1"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/14"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/30"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/43"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/55"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/68"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/82"), (some "357/141/175/319/138/138/326"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/0"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/138"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/204"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/231"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/0"), (some "357/141/175/319/138/204"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
