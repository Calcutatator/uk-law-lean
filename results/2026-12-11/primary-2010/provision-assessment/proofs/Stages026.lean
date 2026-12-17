import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"337/141/231/350/139/138", ⟨2010, 7, 22, by decide +kernel⟩, ⟨["337/141/231/350/0", "337/141/231/350/231", "337/141/231/350/250", "337/141/231/350/264", "337/141/231/350/278", "337/141/231/350/293", "337/141/231/350/306", "337/141/231/350/30", "337/141/231/350/96", "337/141/231/350/112", "337/141/231/350/139", "337/141/231/349/0", "337/141/231/349/138"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"363/142/195/319/138", ⟨2011, 11, 24, by decide +kernel⟩, ⟨["337/141/250/350/0", "337/141/250/350/138/0", "337/141/250/350/138/204", "337/141/250/350/138/231", "337/141/250/350/138/250", "337/141/250/350/204/0", "337/141/250/350/204/138", "337/141/250/350/231", "337/141/250/350/250", "337/141/250/350/264/231", "337/141/250/350/293", "337/141/250/350/1", "337/141/250/350/14", "337/141/250/350/30"], []⟩, (some [.wales]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"363/142/195/319/204/318", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["337/141/250/350/138/138"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"363/142/195/319/204/321", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["337/141/250/350/204/204"], []⟩, (some [.wales]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"363/142/195/319/204/322", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["337/141/250/350/264/0", "337/141/250/350/264/138", "337/141/250/350/264/204"], []⟩, (some [.wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"363/142/195/319/204/323", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["337/141/250/350/278"], []⟩, (some [.wales]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"363/142/195/319/204/324", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["337/141/250/350/306"], []⟩, (some [.wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"337/141/264/350/250/138", ⟨2010, 12, 15, by decide +kernel⟩, ⟨["337/141/264/350/0", "337/141/264/350/138", "337/141/264/350/204", "337/141/264/350/231", "337/141/264/350/250"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/231/350/204"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/231"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/250"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/264"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/278"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/293"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/306"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/1"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/14"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/30"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/43"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/55"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/231/350/68"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/82"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/96"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/112"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/350/125"), (some "337/141/231/350/139"), (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/350/139"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/0/343/0"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/0/343/138"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/0/343/204"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/138/343/0"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/138/343/138"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/138/343/204"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/231/349/138/343/231"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/138/343/250"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/138/343/264"), (some "337/141/231/350/139/138"), (some ⟨2010, 7, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 22, by decide +kernel⟩], 1),
  (⟨(some "337/141/231/349/204/343/0"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/138"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/204"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/231"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/250"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/264"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/278"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/293"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/306"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/231/349/204/343/1"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/14"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/30"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/43"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/55"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/68"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/82"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/96"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/231/349/204/343/112"), none, (some ⟨2010, 9, 24, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/250/350/0"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/138"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/204"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/250/350/231"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/250"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/264"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/278"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/293"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/306"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/1"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/14"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/30"), (some "337/141/250/350/14"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/250/350/0"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨none, (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .targetUnresolved, [], 1),
  (⟨(some "337/141/250/350/138/138"), (some "363/142/195/319/204/318"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/250/350/204/0"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/204/138"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/204/204"), (some "363/142/195/319/204/321"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/231"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/250"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/264/0"), (some "363/142/195/319/204/322"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/264/138"), (some "363/142/195/319/204/322"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/264/204"), (some "363/142/195/319/204/322"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/264/231"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/278"), (some "363/142/195/319/204/323"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/293"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/306"), (some "363/142/195/319/204/324"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/250/350/1"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/14"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/250/350/30"), (some "363/142/195/319/138"), (some ⟨2011, 11, 24, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 24, by decide +kernel⟩], 1),
  (⟨(some "337/141/264/350/0"), (some "337/141/264/350/250/138"), (some ⟨2010, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/264/350/138"), (some "337/141/264/350/250/138"), (some ⟨2010, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/264/350/204"), (some "337/141/264/350/250/138"), (some ⟨2010, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/264/350/231"), (some "337/141/264/350/250/138"), (some ⟨2010, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/264/350/250"), (some "337/141/264/350/250/138"), (some ⟨2010, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2010, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "337/141/278/350/0"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/138"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/204"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/231"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "337/141/278/350/250"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/264"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/278"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/293"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/306"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/1"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/14"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/30"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/43"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/55"), (some "337/141/278/350/256/204"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "337/141/278/350/68"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "337/141/278/350/82"), none, (some ⟨2011, 2, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
