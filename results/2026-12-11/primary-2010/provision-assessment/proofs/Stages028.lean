import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"363/142/209/319/138/324", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/227"], []⟩, (some [.wales]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"363/142/209/319/204/324", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/228"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"363/142/209/319/138/325", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/230"], []⟩, (some [.wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"363/142/209/319/204/325", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/230"], []⟩, (some [.wales]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"363/142/209/319/138/326", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/232"], []⟩, (some [.wales]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"363/142/209/319/204/326", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/232"], []⟩, (some [.wales]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"363/143/178/319/138/328", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/234"], []⟩, (some [.wales]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"363/143/178/319/138/333", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/236"], []⟩, (some [.wales]), .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"363/143/178/319/138/334", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/238"], []⟩, (some [.wales]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"363/142/209/319/231/325", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/238"], []⟩, (some [.wales]), .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"363/142/209/319/138/327", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/240"], []⟩, (some [.wales]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"363/142/209/319/231/326", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["337/141/278/350/243"], []⟩, (some [.wales]), .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"363/143/178/319/138/335", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/245"], []⟩, (some [.wales]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"363/143/178/319/138/336", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["337/141/278/350/248"], []⟩, (some [.wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"363/142/209/319/138/328", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/254/0"], []⟩, (some [.wales]), .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"363/142/209/319/204/327", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/254/0"], []⟩, (some [.wales]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"363/142/209/319/138/333", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/350/255"], []⟩, (some [.wales]), .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"363/142/209/319/204/328", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/350/255"], []⟩, (some [.wales]), .remainder⟩]
private def authorities18 : List StartAuthority := [⟨"363/142/209/319/138/334", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/349/0"], []⟩, (some [.wales]), .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"363/142/209/319/204/333", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/349/0"], []⟩, (some [.wales]), .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"363/142/209/319/138/335", ⟨2012, 1, 3, by decide +kernel⟩, ⟨["337/141/278/349/138"], []⟩, (some [.wales]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"363/142/209/319/204/334", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["337/141/278/349/138"], []⟩, (some [.wales]), .remainder⟩]
private def authorities22 : List StartAuthority := [⟨"337/141/293/350/160/138", ⟨2011, 2, 15, by decide +kernel⟩, ⟨["337/141/293/350/0", "337/141/293/350/138", "337/141/293/350/231", "337/141/293/350/250", "337/141/293/350/264", "337/141/293/350/278", "337/141/293/350/293", "337/141/293/350/306", "337/141/293/350/1", "337/141/293/350/14", "337/141/293/350/30", "337/141/293/350/43", "337/141/293/350/55", "337/141/293/350/68", "337/141/293/350/82", "337/141/293/350/96"], []⟩, none, .whole⟩,
  ⟨"337/141/293/350/160/138", ⟨2011, 2, 15, by decide +kernel⟩, ⟨["337/141/293/350/112", "337/141/293/350/125", "337/141/293/350/139", "337/141/293/350/160", "337/141/293/350/168", "337/141/293/349"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"363/142/246/319/138", ⟨2011, 3, 4, by decide +kernel⟩, ⟨["337/141/293/350/204"], []⟩, (some [.wales]), .whole⟩]
private def authorities24 : List StartAuthority := []
private def authorities25 : List StartAuthority := [⟨"340/141/279/319/138", ⟨2010, 3, 12, by decide +kernel⟩, ⟨["339/141/0/350/0", "339/141/0/350/138", "339/141/0/350/204", "339/141/0/350/231", "339/141/0/350/250", "339/141/0/350/264", "339/141/0/350/278", "339/141/0/350/293", "339/141/0/350/306", "339/141/0/350/1", "339/141/0/350/14", "339/141/0/350/30", "339/141/0/350/43", "339/141/0/350/55", "339/141/0/350/68", "339/141/0/350/82", "339/141/0/350/96", "339/141/0/350/112", "339/141/0/350/125", "339/141/0/350/139", "339/141/0/350/160", "339/141/0/349/0", "339/141/0/349/138", "339/141/0/349/204"], []⟩, (some [.northernIreland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/227"), (some "363/142/209/319/138/324"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/228"), (some "363/142/209/319/204/324"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/230"), (some "363/142/209/319/138/325"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/230"), (some "363/142/209/319/204/325"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/232"), (some "363/142/209/319/138/326"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/232"), (some "363/142/209/319/204/326"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/234"), (some "363/143/178/319/138/328"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/236"), (some "363/143/178/319/138/333"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/238"), (some "363/143/178/319/138/334"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities8, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/238"), (some "363/142/209/319/231/325"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/240"), (some "363/142/209/319/138/327"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/243"), (some "363/142/209/319/231/326"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/245"), (some "363/143/178/319/138/335"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities12, .remainderStartAgrees, [], 1),
  (⟨(some "337/141/278/350/248"), (some "363/143/178/319/138/336"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/254/0"), (some "363/142/209/319/138/328"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/254/0"), (some "363/142/209/319/204/327"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/255"), (some "363/142/209/319/138/333"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/350/255"), (some "363/142/209/319/204/328"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/0"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/138"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/204"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/231"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/250"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/264"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/349/0/343/278"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/293"), (some "363/142/209/319/138/334"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/0"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/138"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/204"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/231"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/250"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/264"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/278"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/0/343/293"), (some "363/142/209/319/204/333"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/138"), (some "363/142/209/319/138/335"), (some ⟨2012, 1, 3, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "337/141/278/349/138"), (some "363/142/209/319/204/334"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/293/350/0"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/138"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/204"), (some "363/142/246/319/138"), (some ⟨2011, 3, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2011, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/204"), (some "337/141/293/350/160/0"), none, (some [.england, .wales]), .qualified⟩, authorities24, .dateUnresolved, [], 1),
  (⟨(some "337/141/293/350/231"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/250"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/264"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/278"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/293"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/306"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/1"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/14"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/293/350/30"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/43"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/55"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/68"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/82"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/96"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/112"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/125"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/139"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/160"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/350/168"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/293/349/343/0"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/293/349/343/138"), (some "337/141/293/350/160/138"), (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2011, 2, 15, by decide +kernel⟩], 1),
  (⟨(some "339/141/0/350/0"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/138"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/204"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/231"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/250"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/264"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "339/141/0/350/278"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/293"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/306"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/1"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/14"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/0/350/30"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/43"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/55"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/68"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/82"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/96"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/112"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/125"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/139"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/350/160"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/349/0"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/349/138/343/0"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "339/141/0/349/138/343/138"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/349/138/343/204"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/0/349/204"), (some "340/141/279/319/138"), (some ⟨2010, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .remainderStartAgrees, [], 1),
  (⟨(some "339/141/1/350/0"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/138"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/204"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/231"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/250"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .targetUnresolved, [], 1),
  (⟨(some "339/141/1/350/278"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/293"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "339/141/1/350/306"), none, (some ⟨2010, 9, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
