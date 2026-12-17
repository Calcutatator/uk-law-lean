import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"337/141/0/350/286/0", ⟨2010, 4, 10, by decide +kernel⟩, ⟨["337/141/0/350/0", "337/141/0/350/204", "337/141/0/350/285", "337/141/0/350/286", "337/141/0/350/287"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"337/141/0/350/286/138", ⟨2010, 2, 10, by decide +kernel⟩, ⟨["337/141/0/349/0/343/125", "337/141/0/349/0/343/139"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"363/156/29/319/138", ⟨2025, 11, 19, by decide +kernel⟩, ⟨["337/141/0/350/281"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"337/141/138/350/112/138", ⟨2010, 5, 17, by decide +kernel⟩, ⟨["337/141/138/350/96", "337/141/138/350/112", "337/141/138/350/125"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/283"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/285"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/286"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/287"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/349/0/343/0"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/204"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/231"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/250"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/264"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/278"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/293"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/349/0/343/306"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/1"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/14"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/30"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/43"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/55"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/68"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/82"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/96"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/112"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/160"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/168"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/349/0/343/173"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/177"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/181"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/183"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/186"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/190"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/0/343/125"), (some "337/141/0/350/286/138"), (some ⟨2010, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 2, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/349/0/343/139"), (some "337/141/0/350/286/138"), (some ⟨2010, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2010, 2, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/349/0/343/0"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/138"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/204"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/231"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/349/0/343/250"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/264"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/278"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/293"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/306"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/1"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/14"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/30"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/43"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/55"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/68"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/82"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/349/0/343/96"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/112"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/160"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/168"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/173"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/177"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/181"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/183"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/186"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/0/343/190"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/349/138"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/349/138"), (some "337/141/0/350/286"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/281"), (some "363/156/29/319/138"), (some ⟨2025, 11, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "337/141/138/350/0"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/138"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/204"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/231"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/250"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/264"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/278"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/293"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/306"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/1"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/14"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/138/350/30"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/43"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/55"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/68"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/82"), (some "337/141/138/350/112/204"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/138/350/96"), (some "337/141/138/350/112/138"), (some ⟨2010, 5, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "337/141/138/350/112"), (some "337/141/138/350/112/138"), (some ⟨2010, 5, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "337/141/138/350/125"), (some "337/141/138/350/112/138"), (some ⟨2010, 5, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2010, 5, 17, by decide +kernel⟩], 1),
  (⟨(some "337/141/138/350/0"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/138"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/204"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/231"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/138/350/250"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/264"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/278"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/293"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/306"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/1"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/14"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/30"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/43"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/55"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/68"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/138/350/82"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
