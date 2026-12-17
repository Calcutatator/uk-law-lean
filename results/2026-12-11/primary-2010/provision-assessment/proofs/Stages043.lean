import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/187/319/138/321", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/350/139", "356/141/181/350/160", "356/141/181/350/168", "356/141/181/350/173", "356/141/181/350/177", "356/141/181/350/181"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/187/319/138/322", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/350/238", "356/141/181/350/240"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/187/319/138/318", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/350/0", "356/141/181/350/138", "356/141/181/350/204", "356/141/181/350/231", "356/141/181/350/250", "356/141/181/350/264", "356/141/181/350/278", "356/141/181/350/293", "356/141/181/350/306", "356/141/181/350/1", "356/141/181/350/14", "356/141/181/350/30", "356/141/181/350/43", "356/141/181/350/55", "356/141/181/350/68", "356/141/181/350/82", "356/141/181/350/96", "356/141/181/350/112", "356/141/181/350/125"], []⟩, none, .whole⟩,
  ⟨"357/141/187/319/138/318", ⟨2010, 11, 11, by decide +kernel⟩, ⟨["356/141/181/349/0", "356/141/181/349/138"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/130/319/204/318", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/190/231"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/130/319/204/321", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/210/0", "356/141/181/350/210/138", "356/141/181/350/210/204", "356/141/181/350/210/231", "356/141/181/350/210/250"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/130/319/204/322", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/216"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/130/319/204/323", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/219"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/130/319/204/324", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/222"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/130/319/204/325", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/350/228"], []⟩, none, .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/130/319/204/326", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/349/231"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/130/319/204/327/328", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/349/250/343/231/204"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/130/319/204/327/329", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/349/250/343/278/204/321", "356/141/181/349/250/343/278/231/321", "356/141/181/349/250/343/278/250"], []⟩, none, .whole⟩,
  ⟨"357/141/130/319/204/327/329", ⟨2010, 7, 27, by decide +kernel⟩, ⟨["356/141/181/349/250/343/278/231/323"], []⟩, none, .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/40/319/138/318", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/350/183"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"357/141/40/319/204/318", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/186"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/141/40/319/204/321", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/190/0", "356/141/181/350/190/138", "356/141/181/350/190/204"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/141/40/319/204/322", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/205"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/141/40/319/204/323", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/210/264"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"357/141/40/319/204/324", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/213"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"357/141/40/319/204/325", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/225"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"357/141/40/319/204/326", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/227"], []⟩, none, .whole⟩]
private def authorities20 : List StartAuthority := [⟨"357/141/40/319/138/321", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/350/228"], []⟩, none, .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"357/141/40/319/204/327", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/350/228"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/350/139"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/160"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/168"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/173"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/177"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/181"), (some "357/141/187/319/138/321"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/238"), (some "357/141/187/319/138/322"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/240"), (some "357/141/187/319/138/322"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/0"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/138"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/204"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/231"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/0/343/250"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/264"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/278"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/293"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/306"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/1"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/14"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/30"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/43"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/55"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/68"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/82"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/0/343/96"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/112"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/0/343/125"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/0"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/138"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/204"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/231"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/250"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/264"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/278"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/293"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/306"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/138/343/1"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/14"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/30"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/43"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/55"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/68"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/82"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/96"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/112"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/125"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/139"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/160"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/138/343/168"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/173"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/177"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/181"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/183"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/186"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/190"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/198"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/205"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/210"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/213"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/216"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/138/343/219"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/222"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/225"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/227"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/228"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/230"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/232"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/234"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/236"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/138/343/238"), (some "357/141/187/319/138/318"), (some ⟨2010, 11, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/190/231"), (some "357/141/130/319/204/318"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/210/0"), (some "357/141/130/319/204/321"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/350/210/138"), (some "357/141/130/319/204/321"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/210/204"), (some "357/141/130/319/204/321"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/210/231"), (some "357/141/130/319/204/321"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/210/250"), (some "357/141/130/319/204/321"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/216"), (some "357/141/130/319/204/322"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/219"), (some "357/141/130/319/204/323"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/222"), (some "357/141/130/319/204/324"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/228"), (some "357/141/130/319/204/325"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/231"), (some "357/141/130/319/204/326"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/231/204"), (some "357/141/130/319/204/327/328"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2010, 7, 27, by decide +kernel⟩], 1),
  (⟨none, (some "357/141/130/319/204/327/329"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities11, .targetUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/278/231/323"), (some "357/141/130/319/204/327/329"), (some ⟨2010, 7, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities11, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/350/183"), (some "357/141/40/319/138/318"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/186"), (some "357/141/40/319/204/318"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/190/0"), (some "357/141/40/319/204/321"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/190/138"), (some "357/141/40/319/204/321"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/190/204"), (some "357/141/40/319/204/321"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/205"), (some "357/141/40/319/204/322"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/210/264"), (some "357/141/40/319/204/323"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/213"), (some "357/141/40/319/204/324"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/225"), (some "357/141/40/319/204/325"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/227"), (some "357/141/40/319/204/326"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/350/228"), (some "357/141/40/319/138/321"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/350/228"), (some "357/141/40/319/204/327"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
