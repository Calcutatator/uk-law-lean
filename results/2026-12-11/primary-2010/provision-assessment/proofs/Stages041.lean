import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"357/145/247/319/138/318", ⟨2014, 3, 8, by decide +kernel⟩, ⟨["356/141/96/350/177", "356/141/96/350/181", "356/141/96/350/183", "356/141/96/350/186", "356/141/96/350/190", "356/141/96/350/198", "356/141/96/350/205"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"357/145/247/319/138/321", ⟨2014, 3, 8, by decide +kernel⟩, ⟨["356/141/96/350/210"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/142/207/319/138/318", ⟨2012, 1, 9, by decide +kernel⟩, ⟨["356/141/96/350/219"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/142/207/319/138/321", ⟨2012, 1, 9, by decide +kernel⟩, ⟨["356/141/96/350/222"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/207/319/138/322", ⟨2012, 1, 9, by decide +kernel⟩, ⟨["356/141/96/350/225"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/202/319/138/318", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["356/141/96/350/227"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/202/319/138/321", ⟨2011, 1, 31, by decide +kernel⟩, ⟨["356/141/96/350/228"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/207/319/138/323", ⟨2012, 1, 9, by decide +kernel⟩, ⟨["356/141/96/350/230"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/143/262/319/138", ⟨2012, 3, 26, by decide +kernel⟩, ⟨["356/141/96/350/243"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/142/61/319/138", ⟨2011, 2, 10, by decide +kernel⟩, ⟨["356/141/96/350/244"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/98/319/138", ⟨2010, 6, 30, by decide +kernel⟩, ⟨["356/141/125/350/0", "356/141/125/350/138", "356/141/125/350/204"], []⟩, none, .qualified⟩,
  ⟨"357/141/98/319/138", ⟨2010, 10, 1, by decide +kernel⟩, ⟨["356/141/125/350/0", "356/141/125/350/138", "356/141/125/350/204"], []⟩, none, .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"357/142/58/319/138", ⟨2011, 7, 1, by decide +kernel⟩, ⟨["356/141/173"], ["356/141/173/349/0/343/264"]⟩, (some [.england, .wales, .northernIreland]), .remainder⟩,
  ⟨"357/142/58/319/138", ⟨2011, 7, 1, by decide +kernel⟩, ⟨["356/141/173"], ["356/141/173/349/0/343/204", "356/141/173/349/0/343/231", "356/141/173/349/0/343/250"]⟩, (some [.scotland]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/26/319/138/318", ⟨2011, 6, 22, by decide +kernel⟩, ⟨["356/141/177/350/198"], []⟩, none, .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"357/143/107/319/138/318", ⟨2012, 7, 30, by decide +kernel⟩, ⟨["356/141/177/350/232/138", "356/141/177/350/232/204", "356/141/177/350/232/250", "356/141/177/350/232/264"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/143/24/319/138/318", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["356/141/177/350/234/0"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/143/24/319/138/321", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["356/141/177/349/0/343/138", "356/141/177/349/0/343/204", "356/141/177/349/0/343/231", "356/141/177/349/0/343/264", "356/141/177/349/0/343/278", "356/141/177/349/0/343/293", "356/141/177/349/0/343/306", "356/141/177/349/0/343/1/138"], []⟩, none, .whole⟩,
  ⟨"357/143/24/319/138/321", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["356/141/177/350/234/138"], []⟩, none, .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"357/145/91/319/138", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["356/141/177/350/238"], []⟩, none, .whole⟩,
  ⟨"357/145/91/319/138", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["356/141/177/350/243", "356/141/177/349/138"], []⟩, none, .qualified⟩]
private def authorities18 : List StartAuthority := [⟨"357/143/107/319/138/321", ⟨2012, 7, 30, by decide +kernel⟩, ⟨["356/141/177/350/243", "356/141/177/349/138"], []⟩, none, .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"357/143/24/319/138/322", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["356/141/177/350/243", "356/141/177/349/138"], []⟩, none, .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"357/142/26/319/138/322", ⟨2011, 6, 22, by decide +kernel⟩, ⟨["356/141/177/350/243"], []⟩, none, .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"357/142/26/319/138/321", ⟨2011, 6, 22, by decide +kernel⟩, ⟨["356/141/177/349/138"], []⟩, none, .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"357/154/292/319/138", ⟨2023, 7, 17, by decide +kernel⟩, ⟨["356/141/177/350/125"], []⟩, none, .qualified⟩]
private def authorities23 : List StartAuthority := [⟨"357/154/292/319/204/318", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["356/141/177/350/125"], []⟩, none, .remainder⟩]
private def authorities24 : List StartAuthority := [⟨"357/154/292/319/204/321", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["356/141/177/350/139"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"357/154/292/319/204/322", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["356/141/177/350/160"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/96/350/186"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/190"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/190"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/198"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/198"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/205"), (some "357/145/247/319/138/318"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/96/350/205"), none, (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/96/350/210"), (some "357/145/247/319/138/321"), (some ⟨2014, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/219"), (some "357/142/207/319/138/318"), (some ⟨2012, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/222"), (some "357/142/207/319/138/321"), (some ⟨2012, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/225"), (some "357/142/207/319/138/322"), (some ⟨2012, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/227"), (some "357/141/202/319/138/318"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/96/350/228"), (some "357/141/202/319/138/321"), (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/230"), (some "357/142/207/319/138/323"), (some ⟨2012, 1, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 1, 9, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/243"), (some "357/143/262/319/138"), (some ⟨2012, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 3, 26, by decide +kernel⟩], 1),
  (⟨(some "356/141/96/350/244"), (some "357/142/61/319/138"), (some ⟨2011, 2, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 2, 10, by decide +kernel⟩], 1),
  (⟨(some "356/141/125/350/0"), (some "357/141/98/319/138"), (some ⟨2010, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/125/350/0"), (some "357/141/98/319/138"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/125/350/138"), (some "357/141/98/319/138"), (some ⟨2010, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/125/350/138"), (some "357/141/98/319/138"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/125/350/204"), (some "357/141/98/319/138"), (some ⟨2010, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/125/350/204"), (some "357/141/98/319/138"), (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/0"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/138"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/173/350/204"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/231"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/250"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/264"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/278"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/293"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/306"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/1"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/14"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/30"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/43"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/55"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/173/350/68"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/96/0"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/96/138"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/96/204"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/125/250"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/125/264"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/350/125/278"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/0"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/138"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/204"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/231"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/250"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/173/349/0/343/264"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/278"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/293"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/306"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/1"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/14"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/30"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/43"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/0/343/55"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/173/349/138"), (some "357/142/58/319/138"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/198"), (some "357/142/26/319/138/318"), (some ⟨2011, 6, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/232/138"), (some "357/143/107/319/138/318"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 7, 30, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/177/350/232/204"), (some "357/143/107/319/138/318"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 7, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/232/250"), (some "357/143/107/319/138/318"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 7, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/232/264"), (some "357/143/107/319/138/318"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 7, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/234/0"), (some "357/143/24/319/138/318"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/234/138"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/238"), (some "357/145/91/319/138"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2014, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/243"), (some "357/145/91/319/138"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/243"), (some "357/143/107/319/138/321"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/243"), (some "357/143/24/319/138/322"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/243"), (some "357/142/26/319/138/322"), (some ⟨2011, 6, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/349/0/343/138"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/204"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/177/349/0/343/231"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/264"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/278"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/293"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/306"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/0/343/1/138"), (some "357/143/24/319/138/321"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 5, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/349/138"), (some "357/145/91/319/138"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/349/138"), (some "357/143/107/319/138/321"), (some ⟨2012, 7, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/349/138"), (some "357/143/24/319/138/322"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/349/138"), (some "357/142/26/319/138/321"), (some ⟨2011, 6, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/125"), (some "357/154/292/319/138"), (some ⟨2023, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "356/141/177/350/125"), (some "357/154/292/319/204/318"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities23, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/177/350/139"), (some "357/154/292/319/204/321"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2024, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/177/350/160"), (some "357/154/292/319/204/322"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2024, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/232"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/0"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/138"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/204"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/231"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/250"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/264"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/278"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/293"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/306"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
