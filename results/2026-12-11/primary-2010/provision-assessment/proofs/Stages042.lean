import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"357/145/214/319/138", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["356/141/181/350/243/0"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"357/144/192/319/138/318", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["356/141/181/350/232"], []⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"357/144/192/319/138/321/328", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["356/141/181/349/264/343/222/204"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/144/192/319/138/321/329", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["356/141/181/349/264/343/228", "356/141/181/349/264/343/230", "356/141/181/349/264/343/232", "356/141/181/349/264/343/234"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/144/192/319/138/321/330", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["356/141/181/349/264/343/245/138"], []⟩, none, .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"357/143/206/319/138/318", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["356/141/181/350/243/138", "356/141/181/350/243/204", "356/141/181/350/243/231", "356/141/181/350/243/250"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/143/206/319/204/0/321", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["356/141/181/350/244/0", "356/141/181/349/278"], []⟩, none, .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"357/143/206/319/138/321", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["356/141/181/350/244/138", "356/141/181/350/244/204", "356/141/181/350/244/231", "356/141/181/350/244/250"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/142/39/319/138/318", ⟨2011, 5, 24, by decide +kernel⟩, ⟨["356/141/181/350/198"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/142/39/319/138/321", ⟨2011, 5, 24, by decide +kernel⟩, ⟨["356/141/181/350/228", "356/141/181/349/250"], []⟩, none, .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"357/142/39/319/138/322", ⟨2011, 5, 24, by decide +kernel⟩, ⟨["356/141/181/350/230"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/142/244/319/204/318", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["356/141/181/350/244/0"], []⟩, none, .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/244/319/204/321/328", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["356/141/181/349/278/343/0", "356/141/181/349/278/343/138", "356/141/181/349/278/343/204"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/142/244/319/204/321/329", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["356/141/181/349/278/343/250/321"], []⟩, none, .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"357/142/244/319/204/321/330", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["356/141/181/349/278/343/250/231"], []⟩, none, .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"357/142/244/319/204/321/331", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["356/141/181/349/278/343/264"], []⟩, none, .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"357/141/187/319/138/318", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/350/0", "356/141/181/350/138", "356/141/181/350/204", "356/141/181/350/231", "356/141/181/350/250", "356/141/181/350/264", "356/141/181/350/278", "356/141/181/350/293", "356/141/181/350/306", "356/141/181/350/1", "356/141/181/350/14", "356/141/181/350/30", "356/141/181/350/43", "356/141/181/350/55", "356/141/181/350/68", "356/141/181/350/82", "356/141/181/350/96", "356/141/181/350/112", "356/141/181/350/125"], []⟩, none, .whole⟩,
  ⟨"357/141/187/319/138/318", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/349/0", "356/141/181/349/138"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/264/343/1"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/14"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/30"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/43"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/55"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/68"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/82"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/96"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/112"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/125"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/139"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/160"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/264/343/168"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/173"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/177"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/181"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/183"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/186"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/190"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/198"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/205"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/210"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/213"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/216"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/264/343/219"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/222/0"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/222/138"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/225"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/227"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/236"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/238"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/240"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/243"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/244"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/245/0"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/245/138"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/264/343/245/204"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/248"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/249"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/349/264/343/251"), none, (some ⟨2011, 10, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/350/243/0"), (some "357/145/214/319/138"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/232"), (some "357/144/192/319/138/318"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/222/204"), (some "357/144/192/319/138/321/328"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/228"), (some "357/144/192/319/138/321/329"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/230"), (some "357/144/192/319/138/321/329"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/232"), (some "357/144/192/319/138/321/329"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/234"), (some "357/144/192/319/138/321/329"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/264/343/245/138"), (some "357/144/192/319/138/321/330"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/350/243/0"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/181/350/243/138"), (some "357/143/206/319/138/318"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/243/204"), (some "357/143/206/319/138/318"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/243/231"), (some "357/143/206/319/138/318"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/243/250"), (some "357/143/206/319/138/318"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/244/0"), (some "357/143/206/319/204/0/321"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/181/350/244/138"), (some "357/143/206/319/138/321"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/244/204"), (some "357/143/206/319/138/321"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/244/231"), (some "357/143/206/319/138/321"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/244/250"), (some "357/143/206/319/138/321"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/278/343/231"), (some "357/143/206/319/204/0/321"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨none, (some "357/143/206/319/204/0/321"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .targetUnresolved, [], 2)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/278/343/264"), (some "357/143/206/319/204/0/321"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/198"), (some "357/142/39/319/138/318"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/228"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/230"), (some "357/142/39/319/138/322"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 5, 24, by decide +kernel⟩], 1),
  (⟨none, (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/293"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/306"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/1"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/14"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/30"), (some "357/142/39/319/138/321"), (some ⟨2011, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/244/0"), (some "357/142/244/319/204/318"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/278/343/0"), (some "357/142/244/319/204/321/328"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/278/343/138"), (some "357/142/244/319/204/321/328"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/278/343/204"), (some "357/142/244/319/204/321/328"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨none, (some "357/142/244/319/204/321/329"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities14, .targetUnresolved, [], 1),
  (⟨(some "356/141/181/349/278/343/250/231"), (some "357/142/244/319/204/321/330"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/278/343/264"), (some "357/142/244/319/204/321/331"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/0"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/138"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/204"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/231"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/250"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/264"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/278"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/350/293"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/306"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/1"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/14"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/30"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/43"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/55"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/68"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/82"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/96"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/112"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/125"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
