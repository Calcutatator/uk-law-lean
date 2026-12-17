import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"357/141/164/319/204/138/322", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/204"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"357/141/164/319/204/0", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/231"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"357/141/164/319/204/138/323", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/264"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"357/142/169/319/231/318", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["356/141/198/350/14"], []⟩, (some [.wales]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"357/142/109/319/204/318", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/350/14"], []⟩, (some [.england]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"357/142/169/319/231/321", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["356/141/198/350/30"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/142/277/319/231/0/318", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/55"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/142/277/319/231/138", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/68"], []⟩, (some [.wales]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"357/142/312/319/138/318", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/198/350/68"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"357/142/277/319/204/318", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/96/0", "356/141/198/350/96/231"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/142/277/319/204/318", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/96/138", "356/141/198/350/96/204"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"357/142/169/319/231/322", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["356/141/198/350/112"], []⟩, (some [.wales]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/142/109/319/204/321", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/350/112"], []⟩, (some [.england]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/169/319/204/0/318", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/350/186"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"357/143/140/319/138/318", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["356/141/198/350/205"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities15 : List StartAuthority := [⟨"357/142/277/319/231/0/323", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/205"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"357/143/303/319/204/318", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/210"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"357/142/169/319/204/138/318", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/350/210"], []⟩, (some [.wales]), .qualified⟩]
private def authorities18 : List StartAuthority := [⟨"357/142/109/319/204/322", ⟨2011, 7, 19, by decide +kernel⟩, ⟨["356/141/198/350/210"], []⟩, (some [.england]), .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"357/142/277/319/204/324", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/210"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"357/142/277/319/231/0/324", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/210"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"363/149/258/319/138/318", ⟨2018, 5, 2, by decide +kernel⟩, ⟨["356/141/198/350/213"], []⟩, (some [.wales]), .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"363/149/258/319/204/318", ⟨2019, 1, 7, by decide +kernel⟩, ⟨["356/141/198/350/213"], []⟩, (some [.wales]), .remainder⟩]
private def authorities23 : List StartAuthority := [⟨"363/147/291/319/138/318", ⟨2016, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/216"], []⟩, (some [.wales]), .qualified⟩]
private def authorities24 : List StartAuthority := [⟨"357/144/81/319/204/318", ⟨2013, 7, 30, by decide +kernel⟩, ⟨["356/141/198/350/216"], []⟩, (some [.england]), .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"357/142/169/319/204/0/321", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/350/216"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"357/142/277/319/204/325", ⟨2011, 4, 1, by decide +kernel⟩, ⟨["356/141/198/350/219"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities27 : List StartAuthority := [⟨"357/141/164/319/204/204", ⟨2010, 9, 1, by decide +kernel⟩, ⟨["356/141/198/350/225"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities28 : List StartAuthority := [⟨"357/142/277/319/231/0/325", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/350/227"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities29 : List StartAuthority := [⟨"357/142/196/319/204/318", ⟨2011, 12, 1, by decide +kernel⟩, ⟨["356/141/198/350/228"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities30 : List StartAuthority := [⟨"357/142/312/319/138/321", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/198/350/228"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities31 : List StartAuthority := [⟨"357/142/196/319/204/321", ⟨2011, 12, 1, by decide +kernel⟩, ⟨["356/141/198/350/230"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities32 : List StartAuthority := [⟨"357/142/312/319/138/322", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/198/350/230"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities33 : List StartAuthority := [⟨"357/142/169/319/204/0/322", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/350/240"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities34 : List StartAuthority := [⟨"363/145/212/319/138", ⟨2015, 1, 1, by decide +kernel⟩, ⟨["356/141/198/350/243"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities35 : List StartAuthority := [⟨"357/143/140/319/138/321", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["356/141/198/349/0/343/0", "356/141/198/349/0/343/138", "356/141/198/349/0/343/204", "356/141/198/349/0/343/231", "356/141/198/349/0/343/250", "356/141/198/349/0/343/264", "356/141/198/349/0/343/278", "356/141/198/349/0/343/293", "356/141/198/349/0/343/306", "356/141/198/349/0/343/1", "356/141/198/349/0/343/14", "356/141/198/349/0/343/30", "356/141/198/349/0/343/43", "356/141/198/349/0/343/55"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/143/140/319/138/321", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["356/141/198/349/0/343/68", "356/141/198/349/0/343/82"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities36 : List StartAuthority := [⟨"357/142/277/319/231/0/326", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/0/343/68", "356/141/198/349/0/343/82"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities37 : List StartAuthority := [⟨"357/142/277/319/231/0/327", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/0/343/96"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities38 : List StartAuthority := [⟨"357/143/303/319/204/321", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/183", "356/141/198/349/138/343/186", "356/141/198/349/138/343/210", "356/141/198/349/138/343/216", "356/141/198/349/138/343/219"], []⟩, (some [.england, .wales]), .whole⟩,
  ⟨"357/143/303/319/204/321", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["356/141/198/349/138/343/213/0", "356/141/198/349/138/343/213/138", "356/141/198/349/138/343/213/204", "356/141/198/349/138/343/213/250", "356/141/198/349/138/343/213/264", "356/141/198/349/138/343/213/278"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities39 : List StartAuthority := [⟨"357/142/169/319/204/138/321", ⟨2011, 10, 1, by decide +kernel⟩, ⟨["356/141/198/349/138/343/0", "356/141/198/349/138/343/138", "356/141/198/349/138/343/204", "356/141/198/349/138/343/231", "356/141/198/349/138/343/250", "356/141/198/349/138/343/264", "356/141/198/349/138/343/278", "356/141/198/349/138/343/293", "356/141/198/349/138/343/306", "356/141/198/349/138/343/1", "356/141/198/349/138/343/14", "356/141/198/349/138/343/30", "356/141/198/349/138/343/43", "356/141/198/349/138/343/55", "356/141/198/349/138/343/68", "356/141/198/349/138/343/82", "356/141/198/349/138/343/96", "356/141/198/349/138/343/112", "356/141/198/349/138/343/125", "356/141/198/349/138/343/139", "356/141/198/349/138/343/160", "356/141/198/349/138/343/168", "356/141/198/349/138/343/173", "356/141/198/349/138/343/177"], []⟩, (some [.wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/138"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/204"), (some "357/141/164/319/204/138/322"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/204"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/231"), (some "357/141/164/319/204/0"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/231"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/250"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/264"), (some "357/141/164/319/204/138/323"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/264"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/278"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/293"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/306"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/1"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/14"), (some "357/142/169/319/231/318"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/14"), (some "357/142/109/319/204/318"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/30"), (some "357/142/169/319/231/321"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/43"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/55"), (some "357/142/277/319/231/0/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/68"), (some "357/142/277/319/231/138"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/68"), (some "357/142/312/319/138/318"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/82/0"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/82/138"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/82/204"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/96/0"), (some "357/142/277/319/204/318"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/96/231"), (some "357/142/277/319/204/318"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/96/138"), (some "357/142/277/319/204/318"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/96/204"), (some "357/142/277/319/204/318"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/96/138"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/96/204"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/112"), (some "357/142/169/319/231/322"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/112"), (some "357/142/109/319/204/321"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/186"), (some "357/142/169/319/204/0/318"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/190"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/198"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/205"), (some "357/143/140/319/138/318"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities14, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/198/350/205"), (some "357/142/277/319/231/0/323"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/210"), (some "357/143/303/319/204/318"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/210"), (some "357/142/169/319/204/138/318"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/210"), (some "357/142/109/319/204/322"), (some ⟨2011, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/210"), (some "357/142/277/319/204/324"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/210"), (some "357/142/277/319/231/0/324"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/210"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/213"), (some "363/149/258/319/138/318"), (some ⟨2018, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/213"), (some "363/149/258/319/204/318"), (some ⟨2019, 1, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/216"), (some "363/147/291/319/138/318"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/216"), (some "357/144/81/319/204/318"), (some ⟨2013, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/216"), (some "357/142/169/319/204/0/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/219"), (some "357/142/277/319/204/325"), (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/219"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/222"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/225"), (some "357/141/164/319/204/204"), (some ⟨2010, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/225"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/227"), (some "357/142/277/319/231/0/325"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities28, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/228"), (some "357/142/196/319/204/318"), (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/228"), (some "357/142/312/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/230"), (some "357/142/196/319/204/321"), (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/230"), (some "357/142/312/319/138/322"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/232"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/234"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/236"), (some "363/143/158/319/138"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/236"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/350/238"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/240"), (some "357/142/169/319/204/0/322"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities33, .wholeStartAgrees, [⟨2011, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/350/243"), (some "363/145/212/319/138"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/350/243"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/244"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/350/245"), none, (some ⟨2010, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/198/349/0/343/0"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/138"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/204"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/231"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/250"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/264"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/0/343/278"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/293"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/306"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/1"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/14"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/30"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/43"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/55"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/68"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/82"), (some "357/143/140/319/138/321"), (some ⟨2012, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/68"), (some "357/142/277/319/231/0/326"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/0/343/82"), (some "357/142/277/319/231/0/326"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities36, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/198/349/0/343/96"), (some "357/142/277/319/231/0/327"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities37, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/183"), (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2012, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/186"), (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2012, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/210"), (some "357/143/303/319/204/321"), (some ⟨2012, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities38, .wholeStartAgrees, [⟨2012, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "356/141/198/349/138/343/0"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/138"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/204"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/231"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/250"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/264"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/278"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "356/141/198/349/138/343/293"), (some "357/142/169/319/204/138/321"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
