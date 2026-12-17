import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"363/149/258/319/204/321", ⟨2019, 1, 7, by decide +kernel⟩, ⟨["356/141/198/349/204/343/0", "356/141/198/349/204/343/138", "356/141/198/349/204/343/204", "356/141/198/349/204/343/231", "356/141/198/349/204/343/250", "356/141/198/349/204/343/264", "356/141/198/349/204/343/278", "356/141/198/349/204/343/293", "356/141/198/349/204/343/306", "356/141/198/349/204/343/1", "356/141/198/349/204/343/14", "356/141/198/349/204/343/30", "356/141/198/349/204/343/43", "356/141/198/349/204/343/55", "356/141/198/349/204/343/68", "356/141/198/349/204/343/82", "356/141/198/349/204/343/96", "356/141/198/349/204/343/112", "356/141/198/349/204/343/125", "356/141/198/349/204/343/139", "356/141/198/349/204/343/160", "356/141/198/349/204/343/168", "356/141/198/349/204/343/173", "356/141/198/349/204/343/177", "356/141/198/349/204/343/181", "356/141/198/349/204/343/183", "356/141/198/349/204/343/186", "356/141/198/349/204/343/190"], []⟩, (some [.wales]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"363/147/291/319/138/321", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/138", "356/141/198/349/231/343/231", "356/141/198/349/231/343/278", "356/141/198/349/231/343/1"], []⟩, (some [.wales]), .remainder⟩,
  ⟨"363/147/291/319/138/321", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/204", "356/141/198/349/231/343/250", "356/141/198/349/231/343/264", "356/141/198/349/231/343/293", "356/141/198/349/231/343/306", "356/141/198/349/231/343/14", "356/141/198/349/231/343/43", "356/141/198/349/231/343/55"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := []
private def authorities3 : List StartAuthority := [⟨"363/147/291/319/138/323", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/139", "356/141/198/349/231/343/160", "356/141/198/349/231/343/173", "356/141/198/349/231/343/177", "356/141/198/349/231/343/183", "356/141/198/349/231/343/190", "356/141/198/349/231/343/198", "356/141/198/349/231/343/219", "356/141/198/349/231/343/222", "356/141/198/349/231/343/225", "356/141/198/349/231/343/234"], []⟩, (some [.wales]), .whole⟩,
  ⟨"363/147/291/319/138/323", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/168", "356/141/198/349/231/343/181", "356/141/198/349/231/343/186", "356/141/198/349/231/343/216"], []⟩, (some [.wales]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"357/144/81/319/204/321", ⟨2013, 7, 30, by decide +kernel⟩, ⟨["356/141/198/349/231/343/138", "356/141/198/349/231/343/1", "356/141/198/349/231/343/181"], []⟩, (some [.england]), .qualified⟩,
  ⟨"357/144/81/319/204/321", ⟨2013, 7, 30, by decide +kernel⟩, ⟨["356/141/198/349/231/343/204", "356/141/198/349/231/343/250", "356/141/198/349/231/343/264", "356/141/198/349/231/343/293", "356/141/198/349/231/343/306", "356/141/198/349/231/343/14", "356/141/198/349/231/343/43", "356/141/198/349/231/343/55", "356/141/198/349/231/343/68", "356/141/198/349/231/343/82", "356/141/198/349/231/343/96", "356/141/198/349/231/343/112", "356/141/198/349/231/343/125", "356/141/198/349/231/343/139", "356/141/198/349/231/343/160", "356/141/198/349/231/343/173", "356/141/198/349/231/343/177", "356/141/198/349/231/343/183", "356/141/198/349/231/343/190", "356/141/198/349/231/343/198", "356/141/198/349/231/343/219", "356/141/198/349/231/343/222", "356/141/198/349/231/343/225", "356/141/198/349/231/343/234"], []⟩, (some [.england]), .whole⟩,
  ⟨"357/144/81/319/204/321", ⟨2013, 7, 30, by decide +kernel⟩, ⟨["356/141/198/349/231/343/231", "356/141/198/349/231/343/278", "356/141/198/349/231/343/30", "356/141/198/349/231/343/168", "356/141/198/349/231/343/186", "356/141/198/349/231/343/216"], []⟩, (some [.england]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/169/319/204/0/323", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/0"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/142/169/319/204/0/324", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/138", "356/141/198/349/231/343/231", "356/141/198/349/231/343/278", "356/141/198/349/231/343/1", "356/141/198/349/231/343/30", "356/141/198/349/231/343/181", "356/141/198/349/231/343/186", "356/141/198/349/231/343/205", "356/141/198/349/231/343/213", "356/141/198/349/231/343/216", "356/141/198/349/231/343/227"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"357/142/169/319/204/0/325", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/168", "356/141/198/349/231/343/210"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/169/319/204/0/326", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/228"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"357/142/169/319/204/0/327", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/230"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"357/142/169/319/204/0/328", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/232"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"357/142/169/319/204/0/333", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/236"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/142/169/319/204/0/334", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/231/343/238"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/277/319/204/333", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/349/250/343/0", "356/141/198/349/250/343/138", "356/141/198/349/250/343/231", "356/141/198/349/250/343/278"], []⟩, (some [.england, .wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/204/343/168"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/173"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/177"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/181"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/183"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/186"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/204/343/190"), (some "363/149/258/319/204/321"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/138"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/204"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/231"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/250"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/264"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/278"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/293"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/306"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/1"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/14"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/43"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/55"), (some "363/147/291/319/138/321"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/30"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/231/343/68"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/231/343/82"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/231/343/96"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/231/343/112"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/125"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/231/343/139"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/160"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/168"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/173"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/177"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/181"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/183"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/186"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/190"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/198"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/216"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/219"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/222"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/225"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/234"), (some "363/147/291/319/138/323"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/138"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/204"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/231"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/250"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/264"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/278"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/293"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/306"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/1"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/14"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/30"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/43"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/55"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/68"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/82"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/96"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/112"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/125"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/139"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/160"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/168"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/173"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/177"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/181"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/183"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/186"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/190"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/198"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/216"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/219"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/222"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/225"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/234"), (some "357/144/81/319/204/321"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/0"), (some "357/142/169/319/204/0/323"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/231/343/138"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/231"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/278"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/1"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/30"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/181"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/186"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/205"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/213"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/216"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/231/343/227"), (some "357/142/169/319/204/0/324"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/168"), (some "357/142/169/319/204/0/325"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/210"), (some "357/142/169/319/204/0/325"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/231/343/228"), (some "357/142/169/319/204/0/326"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/231/343/230"), (some "357/142/169/319/204/0/327"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/231/343/232"), (some "357/142/169/319/204/0/328"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/231/343/236"), (some "357/142/169/319/204/0/333"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/231/343/238"), (some "357/142/169/319/204/0/334"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/250/343/0"), (some "357/142/277/319/204/333"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/250/343/138"), (some "357/142/277/319/204/333"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/250/343/231"), (some "357/142/277/319/204/333"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/250/343/278"), (some "357/142/277/319/204/333"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 4, 1, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
