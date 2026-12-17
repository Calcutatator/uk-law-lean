import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/142/280/319/138", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/216/349/1/343/0", "356/141/216/349/1/343/231", "356/141/216/349/1/343/1"], []⟩, none, .qualified⟩,
  ⟨"357/142/280/319/138", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/216/349/1/343/0", "356/141/216/349/1/343/231", "356/141/216/349/1/343/1"], []⟩, none, .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"357/142/280/319/204", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/216/349/14/343/0", "356/141/216/349/14/343/306"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"357/142/46/319/138/318", ⟨2011, 1, 25, by decide +kernel⟩, ⟨["356/141/216/349/14/343/138/204", "356/141/216/349/14/343/138/250", "356/141/216/349/14/343/138/264", "356/141/216/349/14/343/138/30"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/142/46/319/138/321", ⟨2011, 1, 25, by decide +kernel⟩, ⟨["356/141/216/349/14/343/231", "356/141/216/349/14/343/264"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/142/46/319/204", ⟨2011, 1, 25, by decide +kernel⟩, ⟨["356/141/216/349/14/343/1"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/289/319/138", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/216/349/43"], []⟩, none, .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"357/142/194/319/138/318", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["356/141/228/350/252"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/142/194/319/138/321", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["356/141/228/350/253"], []⟩, none, .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/194/319/138/322", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["356/141/228/349/0/343/14"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/142/194/319/138/323", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["356/141/228/349/138/344/138"], []⟩, none, .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"357/145/117/319/204", ⟨2014, 8, 1, by decide +kernel⟩, ⟨["356/141/278/350/0"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/145/117/319/138", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["356/141/278/350/204"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/144/199/319/138", ⟨2013, 12, 1, by decide +kernel⟩, ⟨["356/141/278/350/231", "356/141/278/350/250", "356/141/278/350/264", "356/141/278/350/278"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/216/349/1/343/1"), (some "357/142/280/319/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/14/343/0"), (some "357/142/280/319/204"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/14/343/306"), (some "357/142/280/319/204"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/14/343/138/204"), (some "357/142/46/319/138/318"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/138/250"), (some "357/142/46/319/138/318"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/138/264"), (some "357/142/46/319/138/318"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/138/30"), (some "357/142/46/319/138/318"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/231"), (some "357/142/46/319/138/321"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/264"), (some "357/142/46/319/138/321"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 1, 25, by decide +kernel⟩], 1),
  (⟨(some "356/141/216/349/14/343/1"), (some "357/142/46/319/204"), (some ⟨2011, 1, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/0"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/138"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/216/349/43/343/204"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/231"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/250"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/264"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/278"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/293"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/1"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/14"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/30"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/43"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/55"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/216/349/43/343/68"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/216/349/43/343/82"), (some "357/142/289/319/138"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/228/350/252"), (some "357/142/194/319/138/318"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "356/141/228/350/253"), (some "357/142/194/319/138/321"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/228/349/0/343/14"), (some "357/142/194/319/138/322"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "356/141/228/349/138/344/138"), (some "357/142/194/319/138/323"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/278/350/0"), (some "357/145/117/319/204"), (some ⟨2014, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2014, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/278/350/204"), (some "357/145/117/319/138"), (some ⟨2014, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2014, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/278/350/231"), (some "357/144/199/319/138"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2013, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/278/350/250"), (some "357/144/199/319/138"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/278/350/264"), (some "357/144/199/319/138"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/278/350/278"), (some "357/144/199/319/138"), (some ⟨2013, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 11 := by decide +kernel
