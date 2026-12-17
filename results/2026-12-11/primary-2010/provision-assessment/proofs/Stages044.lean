import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/141/40/319/138/322", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/204"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/141/40/319/138/323/328", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/0"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/40/319/138/323/329", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/138/321"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/40/319/138/323/330", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/231/0", "356/141/181/349/250/343/231/138/318"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/141/40/319/138/323/331", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/250/0", "356/141/181/349/250/343/250/204"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/141/40/319/138/323/358", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/278/0"], []⟩, none, .whole⟩,
  ⟨"357/141/40/319/138/323/358", ⟨2010, 4, 19, by decide +kernel⟩, ⟨["356/141/181/349/250/343/278/231/323"], []⟩, none, .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"357/141/40/319/204/328/328", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/138/318"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/141/40/319/204/328/329", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/204"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/141/40/319/204/328/330", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/231/138/321"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/141/40/319/204/328/331", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/250/138"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/141/40/319/204/328/358", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/264"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/141/40/319/204/328/359", ⟨2010, 5, 7, by decide +kernel⟩, ⟨["356/141/181/349/250/343/278/138", "356/141/181/349/250/343/278/204/322", "356/141/181/349/250/343/278/231/322"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/141/115/319/204", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/183/350/0", "356/141/183/350/138"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/16/319/138", ⟨2011, 9, 1, by decide +kernel⟩, ⟨["356/141/183/350/204"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/141/115/319/231", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/183/350/231/138", "356/141/183/350/231/204", "356/141/183/350/231/231"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/141/115/319/138", ⟨2010, 7, 19, by decide +kernel⟩, ⟨["356/141/183/350/250", "356/141/183/350/264", "356/141/183/349/204/343/138"], []⟩, none, .whole⟩,
  ⟨"357/141/115/319/138", ⟨2010, 7, 19, by decide +kernel⟩, ⟨["356/141/183/350/181"], []⟩, none, .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"357/144/273/319/138", ⟨2013, 4, 15, by decide +kernel⟩, ⟨["356/141/183/350/293"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"357/144/78/319/138", ⟨2013, 7, 3, by decide +kernel⟩, ⟨["356/141/183/350/1"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"357/143/119/319/138/318", ⟨2012, 7, 16, by decide +kernel⟩, ⟨["356/141/186/350/112", "356/141/186/350/125", "356/141/186/350/139", "356/141/186/350/160", "356/141/186/350/168", "356/141/186/350/173"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"357/143/119/319/138/321", ⟨2012, 7, 16, by decide +kernel⟩, ⟨["356/141/186/349/343/278", "356/141/186/349/343/293"], []⟩, none, .whole⟩,
  ⟨"357/143/119/319/138/321", ⟨2012, 7, 16, by decide +kernel⟩, ⟨["356/141/186/350/222", "356/141/186/349/343/250"], []⟩, none, .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"357/141/180/319/138/318", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/350/138/138", "356/141/190/350/138/204", "356/141/190/350/138/231"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"357/141/180/319/204", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/190/349/0"], []⟩, none, .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"357/141/180/319/138/321", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/350/43"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"357/141/180/319/138/322", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/350/55"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"357/141/180/319/138/323", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/350/96"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"357/141/180/319/138/324", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/350/177/0", "356/141/190/350/177/138"], []⟩, none, .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"357/141/180/319/138/325", ⟨2010, 10, 12, by decide +kernel⟩, ⟨["356/141/190/349/138/343/160", "356/141/190/349/138/343/173", "356/141/190/349/138/343/177/204", "356/141/190/349/138/343/216/138"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"357/142/277/319/231/0/321", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/125"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities28 : List StartAuthority := []
private def authorities29 : List StartAuthority := [⟨"357/142/277/319/231/0/322", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/160"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities30 : List StartAuthority := [⟨"357/142/277/319/204/321", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/168/0/318"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/142/277/319/204/321", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/168/0/321", "356/141/198/350/168/0/322"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities31 : List StartAuthority := [⟨"357/142/277/319/204/322", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/173"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"357/142/277/319/204/323", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/181"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities33 : List StartAuthority := [⟨"357/143/303/319/204/321", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/183", "356/141/198/349/138/343/186", "356/141/198/349/138/343/210", "356/141/198/349/138/343/216", "356/141/198/349/138/343/219"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/143/303/319/204/321", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/213/0", "356/141/198/349/138/343/213/138", "356/141/198/349/138/343/213/204", "356/141/198/349/138/343/213/250", "356/141/198/349/138/343/213/264", "356/141/198/349/138/343/213/278"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities34 : List StartAuthority := [⟨"357/142/169/319/204/138/322", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/198", "356/141/198/349/138/343/205", "356/141/198/349/138/343/222", "356/141/198/349/138/343/225", "356/141/198/349/138/343/228", "356/141/198/349/138/343/230"], []⟩, (some [.wales]), .whole⟩]
private def authorities35 : List StartAuthority := [⟨"357/142/169/319/204/138/323", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/243", "356/141/198/349/138/343/244", "356/141/198/349/138/343/245", "356/141/198/349/138/343/249"], []⟩, (some [.wales]), .whole⟩]
private def authorities36 : List StartAuthority := [⟨"357/142/109/319/204/324", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/349/138/343/198", "356/141/198/349/138/343/205", "356/141/198/349/138/343/222", "356/141/198/349/138/343/225", "356/141/198/349/138/343/228", "356/141/198/349/138/343/230"], []⟩, (some [.england]), .whole⟩]
private def authorities37 : List StartAuthority := [⟨"357/142/109/319/204/325", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/349/138/343/243", "356/141/198/349/138/343/244", "356/141/198/349/138/343/245", "356/141/198/349/138/343/249"], []⟩, (some [.england]), .whole⟩]
private def authorities38 : List StartAuthority := [⟨"357/142/277/319/204/326", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/232", "356/141/198/349/138/343/234", "356/141/198/349/138/343/238", "356/141/198/349/138/343/240", "356/141/198/349/138/343/248"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities39 : List StartAuthority := [⟨"357/142/277/319/204/327", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/251"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities40 : List StartAuthority := [⟨"357/142/277/319/204/328", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/252", "356/141/198/349/138/343/253", "356/141/198/349/138/343/254"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities41 : List StartAuthority := [⟨"357/142/277/319/231/0/328", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/227"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities42 : List StartAuthority := [⟨"357/141/164/319/204/138/318", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/0"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities43 : List StartAuthority := [⟨"357/141/164/319/204/138/321", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/138"], []⟩, (some [.england, .wales]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/204"), (some "357/141/40/319/138/322"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/0"), (some "357/141/40/319/138/323/328"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/138/321"), (some "357/141/40/319/138/323/329"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨none, (some "357/141/40/319/138/323/330"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/250/0"), (some "357/141/40/319/138/323/331"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/250/204"), (some "357/141/40/319/138/323/331"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/278/0"), (some "357/141/40/319/138/323/358"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2010, 4, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/278/231/323"), (some "357/141/40/319/138/323/358"), (some ⟨2010, 4, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/181/349/250/343/138/318"), (some "357/141/40/319/204/328/328"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/204"), (some "357/141/40/319/204/328/329"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/231/138/321"), (some "357/141/40/319/204/328/330"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨(some "356/141/181/349/250/343/250/138"), (some "357/141/40/319/204/328/331"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/181/349/250/343/264"), (some "357/141/40/319/204/328/358"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2010, 5, 7, by decide +kernel⟩], 1),
  (⟨none, (some "357/141/40/319/204/328/359"), (some ⟨2010, 5, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities11, .targetUnresolved, [], 1),
  (⟨(some "356/141/183/350/0"), (some "357/141/115/319/204"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/138"), (some "357/141/115/319/204"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2010, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/204"), (some "357/142/16/319/138"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/231/138"), (some "357/141/115/319/231"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/231/204"), (some "357/141/115/319/231"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/231/231"), (some "357/141/115/319/231"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/250"), (some "357/141/115/319/138"), (some ⟨2010, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2010, 7, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/264"), (some "357/141/115/319/138"), (some ⟨2010, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2010, 7, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/293"), (some "357/144/273/319/138"), (some ⟨2013, 4, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 4, 15, by decide +kernel⟩], 1),
  (⟨(some "356/141/183/350/1"), (some "357/144/78/319/138"), (some ⟨2013, 7, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 7, 3, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/183/350/181"), (some "357/141/115/319/138"), (some ⟨2010, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "356/141/183/349/204/343/138"), (some "357/141/115/319/138"), (some ⟨2010, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2010, 7, 19, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/112"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/125"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/139"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/160"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/168"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/173"), (some "357/143/119/319/138/318"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/350/222"), (some "357/143/119/319/138/321"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/186/349/343/250"), (some "357/143/119/319/138/321"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/186/349/343/278"), (some "357/143/119/319/138/321"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1),
  (⟨(some "356/141/186/349/343/293"), (some "357/143/119/319/138/321"), (some ⟨2012, 7, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 16, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/190/350/138/138"), (some "357/141/180/319/138/318"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/350/138/204"), (some "357/141/180/319/138/318"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/350/138/231"), (some "357/141/180/319/138/318"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/350/138/264"), (some "357/141/180/319/204"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/190/350/43"), (some "357/141/180/319/138/321"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "356/141/190/350/55"), (some "357/141/180/319/138/322"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/350/96"), (some "357/141/180/319/138/323"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/350/177/0"), (some "357/141/180/319/138/324"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "356/141/190/350/177/138"), (some "357/141/180/319/138/324"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "356/141/190/349/0/343/0"), (some "357/141/180/319/204"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/190/349/138/343/160"), (some "357/141/180/319/138/325"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/349/138/343/173"), (some "357/141/180/319/138/325"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/190/349/138/343/177/204"), (some "357/141/180/319/138/325"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/190/349/138/343/216/138"), (some "357/141/180/319/138/325"), (some ⟨2010, 10, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2010, 10, 12, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/125"), (some "357/142/277/319/231/0/321"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities27, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/139"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/160"), (some "357/142/277/319/231/0/322"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/168/0/318"), (some "357/142/277/319/204/321"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/168/0/321"), (some "357/142/277/319/204/321"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/168/0/322"), (some "357/142/277/319/204/321"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/168/0/321"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/168/0/322"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/168/138"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/173"), (some "357/142/277/319/204/322"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/177"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/181"), (some "357/142/277/319/204/323"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/183"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨none, (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities33, .targetUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/216"), (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/219"), (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/222"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/225"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/228"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/230"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/243"), (some "357/142/169/319/204/138/323"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/244"), (some "357/142/169/319/204/138/323"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/245"), (some "357/142/169/319/204/138/323"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/249"), (some "357/142/169/319/204/138/323"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/222"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/225"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/228"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/230"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/243"), (some "357/142/109/319/204/325"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities37, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/244"), (some "357/142/109/319/204/325"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities37, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/245"), (some "357/142/109/319/204/325"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities37, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/249"), (some "357/142/109/319/204/325"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities37, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/232"), (some "357/142/277/319/204/326"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/234"), (some "357/142/277/319/204/326"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/238"), (some "357/142/277/319/204/326"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/240"), (some "357/142/277/319/204/326"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities38, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/248"), (some "357/142/277/319/204/326"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/251"), (some "357/142/277/319/204/327"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities39, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/252"), (some "357/142/277/319/204/328"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities40, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/253"), (some "357/142/277/319/204/328"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities40, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/254"), (some "357/142/277/319/204/328"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities40, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/227"), (some "357/142/277/319/231/0/328"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities41, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/255"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/0"), (some "357/141/164/319/204/138/318"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities42, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/0"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities28, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/138"), (some "357/141/164/319/204/138/321"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities43, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
