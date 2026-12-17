import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"357/142/169/319/204/138/321", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/0", "356/141/198/349/138/343/138", "356/141/198/349/138/343/204", "356/141/198/349/138/343/231", "356/141/198/349/138/343/250", "356/141/198/349/138/343/264", "356/141/198/349/138/343/278", "356/141/198/349/138/343/293", "356/141/198/349/138/343/306", "356/141/198/349/138/343/1", "356/141/198/349/138/343/14", "356/141/198/349/138/343/30", "356/141/198/349/138/343/43", "356/141/198/349/138/343/55", "356/141/198/349/138/343/68", "356/141/198/349/138/343/82", "356/141/198/349/138/343/96", "356/141/198/349/138/343/112", "356/141/198/349/138/343/125", "356/141/198/349/138/343/139", "356/141/198/349/138/343/160", "356/141/198/349/138/343/168", "356/141/198/349/138/343/173", "356/141/198/349/138/343/177"], []⟩, (some [.wales]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"357/142/169/319/204/138/322", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/198", "356/141/198/349/138/343/205", "356/141/198/349/138/343/222", "356/141/198/349/138/343/225", "356/141/198/349/138/343/228", "356/141/198/349/138/343/230"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"357/142/109/319/204/323", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/349/138/343/0", "356/141/198/349/138/343/138", "356/141/198/349/138/343/204", "356/141/198/349/138/343/231", "356/141/198/349/138/343/250", "356/141/198/349/138/343/264", "356/141/198/349/138/343/278", "356/141/198/349/138/343/293", "356/141/198/349/138/343/306", "356/141/198/349/138/343/1", "356/141/198/349/138/343/14", "356/141/198/349/138/343/30", "356/141/198/349/138/343/43", "356/141/198/349/138/343/55", "356/141/198/349/138/343/68", "356/141/198/349/138/343/82", "356/141/198/349/138/343/96", "356/141/198/349/138/343/112", "356/141/198/349/138/343/125", "356/141/198/349/138/343/139", "356/141/198/349/138/343/160", "356/141/198/349/138/343/168", "356/141/198/349/138/343/173", "356/141/198/349/138/343/177"], []⟩, (some [.england]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"357/142/109/319/204/324", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/349/138/343/198", "356/141/198/349/138/343/205", "356/141/198/349/138/343/222", "356/141/198/349/138/343/225", "356/141/198/349/138/343/228", "356/141/198/349/138/343/230"], []⟩, (some [.england]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"357/142/277/319/231/0/333", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/255"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities5 : List StartAuthority := []
private def authorities6 : List StartAuthority := [⟨"363/149/258/319/138/321", ⟨2018, 5, 2, by decide +kernel⟩, ⟨["356/141/198/349/204/343/0", "356/141/198/349/204/343/138", "356/141/198/349/204/343/204", "356/141/198/349/204/343/231", "356/141/198/349/204/343/250", "356/141/198/349/204/343/264", "356/141/198/349/204/343/278", "356/141/198/349/204/343/293", "356/141/198/349/204/343/306", "356/141/198/349/204/343/1", "356/141/198/349/204/343/14", "356/141/198/349/204/343/30", "356/141/198/349/204/343/43", "356/141/198/349/204/343/55", "356/141/198/349/204/343/68", "356/141/198/349/204/343/82", "356/141/198/349/204/343/96", "356/141/198/349/204/343/112", "356/141/198/349/204/343/125", "356/141/198/349/204/343/139", "356/141/198/349/204/343/160", "356/141/198/349/204/343/168", "356/141/198/349/204/343/173", "356/141/198/349/204/343/177", "356/141/198/349/204/343/181", "356/141/198/349/204/343/183", "356/141/198/349/204/343/186", "356/141/198/349/204/343/190"], []⟩, (some [.wales]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"363/149/258/319/204/321", ⟨2019, 1, 7, by decide +kernel⟩, ⟨["356/141/198/349/204/343/0", "356/141/198/349/204/343/138", "356/141/198/349/204/343/204", "356/141/198/349/204/343/231", "356/141/198/349/204/343/250", "356/141/198/349/204/343/264", "356/141/198/349/204/343/278", "356/141/198/349/204/343/293", "356/141/198/349/204/343/306", "356/141/198/349/204/343/1", "356/141/198/349/204/343/14", "356/141/198/349/204/343/30", "356/141/198/349/204/343/43", "356/141/198/349/204/343/55", "356/141/198/349/204/343/68", "356/141/198/349/204/343/82", "356/141/198/349/204/343/96", "356/141/198/349/204/343/112", "356/141/198/349/204/343/125", "356/141/198/349/204/343/139", "356/141/198/349/204/343/160", "356/141/198/349/204/343/168", "356/141/198/349/204/343/173", "356/141/198/349/204/343/177", "356/141/198/349/204/343/181", "356/141/198/349/204/343/183", "356/141/198/349/204/343/186", "356/141/198/349/204/343/190"], []⟩, (some [.wales]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/306"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/1"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/14"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/30"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/43"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/55"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/68"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/82"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/96"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/112"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/125"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/139"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/160"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/168"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/173"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/177"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/198"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/205"), (some "357/142/169/319/204/138/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/0"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/138"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/204"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/231"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/250"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/264"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/278"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/293"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/306"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/1"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/14"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/30"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/43"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/55"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/68"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/82"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/96"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/112"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/138/343/125"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/139"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/160"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/168"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/173"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/177"), (some "357/142/109/319/204/323"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/198"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/205"), (some "357/142/109/319/204/324"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/255"), (some "357/142/277/319/231/0/333"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/198/349/138/343/181"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/138/343/190"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/204/343/0"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/204/343/138"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/204"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/231"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/250"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/264"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/278"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/293"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/306"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/1"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/14"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/30"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/43"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/204/343/55"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/68"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/82"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/96"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/112"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/125"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/139"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/160"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/168"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/173"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/177"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/181"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/204/343/183"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/186"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/190"), (some "363/149/258/319/138/321"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/0"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/138"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/204"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/231"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/250"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/264"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/278"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/293"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/306"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/204/343/1"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/14"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/30"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/43"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/55"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/68"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/82"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/96"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/112"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/125"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/139"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/160"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
