import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"337/141/204/350/112/0", ⟨2010, 7, 11, by decide +kernel⟩, ⟨["337/141/204/350/96", "337/141/204/350/112", "337/141/204/350/125"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"363/142/191/319/138/138", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["337/141/204/350/0", "337/141/204/350/138", "337/141/204/350/204", "337/141/204/350/231/0", "337/141/204/350/231/138", "337/141/204/350/231/231", "337/141/204/350/231/250", "337/141/204/350/231/264", "337/141/204/350/250/0", "337/141/204/350/250/138", "337/141/204/350/250/204", "337/141/204/350/250/250", "337/141/204/350/264", "337/141/204/350/278", "337/141/204/350/293", "337/141/204/350/306", "337/141/204/350/1", "337/141/204/350/14", "337/141/204/350/30", "337/141/204/350/43", "337/141/204/350/55", "337/141/204/350/68", "337/141/204/350/82"], []⟩, (some [.wales]), .whole⟩,
  ⟨"363/142/191/319/138/138", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["337/141/204/349/0", "337/141/204/349/138"], []⟩, (some [.wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"363/142/191/319/138/0", ⟨2011, 11, 28, by decide +kernel⟩, ⟨["337/141/204/350/231/204", "337/141/204/350/250/231"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"337/141/231/350/139/138", ⟨2010, 7, 22, by decide +kernel⟩, ⟨["337/141/231/350/0", "337/141/231/350/231", "337/141/231/350/250", "337/141/231/350/264", "337/141/231/350/278", "337/141/231/350/293", "337/141/231/350/306", "337/141/231/350/30", "337/141/231/350/96", "337/141/231/350/112", "337/141/231/350/139", "337/141/231/349/0", "337/141/231/349/138"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/350/0"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/138"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/204"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/231"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/250"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/264"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/278"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/293"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/306"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/1"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/14"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/30"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/350/43"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/55"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/68"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/82"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/350/96"), (some "337/141/204/350/112/0"), (some ⟨2010, 7, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "337/141/204/350/112"), (some "337/141/204/350/112/0"), (some ⟨2010, 7, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "337/141/204/350/125"), (some "337/141/204/350/112/0"), (some ⟨2010, 7, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "337/141/204/349/0/343/0"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/138"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/204"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/231"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/250"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/349/0/343/264"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/278"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/293"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/306"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/1"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/14"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/30"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/43"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/55"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/68"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/82"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/96"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/349/0/343/112"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/125"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/139"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/160"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/168"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/0"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/138"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/204"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/231"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/250"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/264"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/278"), (some "337/141/204/350/112/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/350/0"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/138"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/204"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨none, (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .targetUnresolved, [], 2),
  (⟨(some "337/141/204/350/231/204"), (some "363/142/191/319/138/0"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/250/231"), (some "363/142/191/319/138/0"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/264"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/278"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/293"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/306"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/1"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/14"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/350/30"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/43"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/55"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/68"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/350/82"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/0"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/138"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/204"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/231"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/250"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/264"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/278"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/349/0/343/293"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/306"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/1"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/14"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/30"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/43"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/55"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/68"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/82"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/96"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/112"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/125"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/204/349/0/343/139"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/160"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/0/343/168"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/0"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/138"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/204"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/231"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/250"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/264"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/204/349/138/343/278"), (some "363/142/191/319/138/138"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/231/350/0"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/138"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
