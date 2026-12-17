import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"337/141/0/350/286/0", ⟨2010, 4, 10, by decide +kernel⟩, ⟨["337/141/0/350/0", "337/141/0/350/204", "337/141/0/350/285", "337/141/0/350/286", "337/141/0/350/287"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"363/141/203/319/138/318", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/138"], []⟩, (some [.wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"363/141/203/319/138/321", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/231"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"363/141/203/319/138/322", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/250"], []⟩, (some [.wales]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"363/141/203/319/138/323", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/264"], []⟩, (some [.wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"363/143/179/319/138", ⟨2012, 11, 1, by decide +kernel⟩, ⟨["337/141/0/350/14/0", "337/141/0/350/14/138", "337/141/0/350/14/250", "337/141/0/350/14/264"], []⟩, (some [.wales]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"363/145/84/319/138/138", ⟨2014, 7, 1, by decide +kernel⟩, ⟨["337/141/0/350/14/204", "337/141/0/350/14/231"], []⟩, (some [.wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"363/141/203/319/138/324", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/96"], []⟩, (some [.wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"363/141/203/319/138/325", ⟨2011, 1, 10, by decide +kernel⟩, ⟨["337/141/0/350/112"], []⟩, (some [.wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/349/112/343/204"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/231"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/250"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/264"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/278"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/293"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/112/343/306"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/125"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/349/139"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/0"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/138"), (some "363/141/203/319/138/318"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "337/141/0/350/138"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/204"), (some "337/141/0/350/286/0"), (some ⟨2010, 4, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 4, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/231"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨none, none, (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "337/141/0/350/231"), (some "363/141/203/319/138/321"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "337/141/0/350/250"), (some "363/141/203/319/138/322"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/250"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/264"), (some "363/141/203/319/138/323"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/264"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/278"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/293"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/306"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/1"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/14"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/14/0"), (some "363/143/179/319/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/14/138"), (some "363/143/179/319/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/14/250"), (some "363/143/179/319/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/14/264"), (some "363/143/179/319/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/14/204"), (some "363/145/84/319/138/138"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2014, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/14/231"), (some "363/145/84/319/138/138"), (some ⟨2014, 7, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2014, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/30"), (some "363/143/127/319/250"), (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/30"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/43"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/55"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/68"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/82"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/96"), (some "363/141/203/319/138/324"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2011, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/96"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/112"), (some "363/141/203/319/138/325"), (some ⟨2011, 1, 10, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 1, 10, by decide +kernel⟩], 1),
  (⟨(some "337/141/0/350/112"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/125"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/125"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/139"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/139"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/160"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/160"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/168"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/168"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/173"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/173"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/177"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/177"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/181"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/181"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/183"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/183"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/186"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/186"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/190"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/190"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/198"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/198"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/205"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/205"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/210"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/210"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/213"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/213"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/216"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/216"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/219"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/219"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/222"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/222"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/225"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/225"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/227"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/227"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/228"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/228"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/230"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/230"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/232"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/0/350/232"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/234"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/234"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/236"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/236"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/238"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/238"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/240"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/240"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/243"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/0/350/243"), (some "337/141/0/350/286/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/0/350/244"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
