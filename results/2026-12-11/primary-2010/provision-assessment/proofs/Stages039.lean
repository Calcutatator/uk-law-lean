import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"351/148/233/319/138/0/321", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["356/141/68/350/138"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"363/152/201/319/138/321", ⟨2021, 3, 31, by decide +kernel⟩, ⟨["356/141/68/350/204"], []⟩, (some [.wales]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"351/148/233/319/138/0/322", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["356/141/68/350/204"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"357/143/76/319/204/318", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/190", "356/141/68/350/198", "356/141/68/350/205", "356/141/68/350/210/0", "356/141/68/350/210/138", "356/141/68/350/210/204", "356/141/68/350/210/231", "356/141/68/350/210/250", "356/141/68/350/210/264", "356/141/68/350/210/278", "356/141/68/350/210/293", "356/141/68/350/210/1"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"357/143/166/319/138/318", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["356/141/68/350/210/306", "356/141/68/349/138"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"357/142/88/319/138/318", ⟨2011, 7, 11, by decide +kernel⟩, ⟨["356/141/68/350/227"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"357/147/298/319/138", ⟨2016, 8, 22, by decide +kernel⟩, ⟨["356/141/68/350/290"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"357/143/166/319/138/321", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["356/141/68/350/316", "356/141/68/349/43/343/138", "356/141/68/349/43/343/250"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"357/143/76/319/204/321", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/2", "356/141/68/350/3", "356/141/68/350/4", "356/141/68/350/5", "356/141/68/350/6", "356/141/68/350/7"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩,
  ⟨"357/143/76/319/204/321", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/7/204", "356/141/68/350/7/231"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"357/143/76/319/204/322", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/350/11"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"357/142/9/319/138/318", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/350/67"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"357/142/9/319/138/321", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/350/69"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"357/142/313/319/138/318", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/68/350/69"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"357/142/313/319/138/321", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/68/350/70", "356/141/68/350/71", "356/141/68/350/72", "356/141/68/350/73", "356/141/68/350/74"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"357/142/9/319/138/322", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/350/75"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities16 : List StartAuthority := [⟨"357/142/313/319/138/322", ⟨2011, 1, 18, by decide +kernel⟩, ⟨["356/141/68/350/77"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"357/142/313/319/204", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["356/141/68/350/80"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities18 : List StartAuthority := [⟨"357/148/11/319/138/318", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["356/141/68/350/90"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"357/148/11/319/138/321", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["356/141/68/350/93/0", "356/141/68/350/93/138", "356/141/68/350/93/204", "356/141/68/350/93/231", "356/141/68/350/93/250", "356/141/68/350/93/278"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"357/143/76/319/138", ⟨2012, 6, 19, by decide +kernel⟩, ⟨["356/141/68/350/135"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities21 : List StartAuthority := [⟨"357/142/185/319/138", ⟨2011, 12, 5, by decide +kernel⟩, ⟨["356/141/68/350/151/0", "356/141/68/350/151/138", "356/141/68/350/151/231"], []⟩, (some [.england, .wales, .scotland]), .remainder⟩]
private def authorities22 : List StartAuthority := [⟨"357/142/88/319/138/321", ⟨2011, 7, 11, by decide +kernel⟩, ⟨["356/141/68/350/151/0"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities23 : List StartAuthority := [⟨"357/142/88/319/138/322", ⟨2011, 7, 11, by decide +kernel⟩, ⟨["356/141/68/350/151/204"], []⟩, (some [.england, .wales, .scotland]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"357/142/88/319/138/323", ⟨2011, 7, 11, by decide +kernel⟩, ⟨["356/141/68/350/151/231"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"357/142/9/319/138/323", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/350/161/0"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"357/141/134/319/204/318", ⟨2010, 8, 4, by decide +kernel⟩, ⟨["356/141/68/350/161/0"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities27 : List StartAuthority := [⟨"357/141/103/319/204/0/318", ⟨2010, 7, 6, by decide +kernel⟩, ⟨["356/141/68/350/161/0"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities28 : List StartAuthority := [⟨"357/142/9/319/138/324", ⟨2011, 4, 5, by decide +kernel⟩, ⟨["356/141/68/350/161/138"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩]
private def authorities29 : List StartAuthority := [⟨"357/143/76/319/204/323", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["356/141/68/349/204"], ["356/141/68/349/204/343/96/250/323"]⟩, (some [.england, .wales, .scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/138"), (some "351/148/233/319/138/0/321"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/204"), (some "363/152/201/319/138/321"), (some ⟨2021, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/204"), (some "351/148/233/319/138/0/322"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/264/264"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/168"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/190"), (some "357/143/76/319/204/318"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/198"), (some "357/143/76/319/204/318"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/205"), (some "357/143/76/319/204/318"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨none, (some "357/143/76/319/204/318"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities4, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/210/306"), (some "357/143/166/319/138/318"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities5, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/68/350/227"), (some "357/142/88/319/138/318"), (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/228/293"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/266/293"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/266/306"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/290"), (some "357/147/298/319/138"), (some ⟨2016, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2016, 8, 22, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/294/293"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/295"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/296"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/297/14"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/311/30"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/313/1"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/313/14"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/314"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/316"), (some "357/143/166/319/138/321"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities8, .remainderStartAgrees, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/2"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/3"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/4"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/5"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/6"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/7"), (some "357/143/76/319/204/321"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/11"), (some "357/143/76/319/204/322"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities10, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/68/350/23/204"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/25/0"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/25/138"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/25/204"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/25/231"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/65/231"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/67"), (some "357/142/9/319/138/318"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/69"), (some "357/142/9/319/138/321"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities12, .remainderStartAgrees, [], 1),
  (⟨(some "356/141/68/350/69"), (some "357/142/313/319/138/318"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/70"), (some "357/142/313/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/71"), (some "357/142/313/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/72"), (some "357/142/313/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/73"), (some "357/142/313/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/74"), (some "357/142/313/319/138/321"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/75"), (some "357/142/9/319/138/322"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2011, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/77"), (some "357/142/313/319/138/322"), (some ⟨2011, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2011, 1, 18, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "357/142/313/319/204"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities17, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/80/204"), (some "357/142/313/319/204"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/90"), (some "357/148/11/319/138/318"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities18, .remainderStartAgrees, [], 1),
  (⟨none, (some "357/148/11/319/138/321"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities19, .targetUnresolved, [], 1),
  (⟨(some "356/141/68/350/124"), none, (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/350/135"), (some "357/143/76/319/138"), (some ⟨2012, 6, 19, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/151/0"), (some "357/142/185/319/138"), (some ⟨2011, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/151/231"), (some "357/142/185/319/138"), (some ⟨2011, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/151/0"), (some "357/142/88/319/138/321"), (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/151/138"), (some "357/142/185/319/138"), (some ⟨2011, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/151/204"), (some "357/142/88/319/138/322"), (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2011, 7, 11, by decide +kernel⟩], 1),
  (⟨(some "356/141/68/350/151/231"), (some "357/142/88/319/138/323"), (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities24, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/350/161/0"), (some "357/142/9/319/138/323"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/161/0"), (some "357/141/134/319/204/318"), (some ⟨2010, 8, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/161/0"), (some "357/141/103/319/204/0/318"), (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/350/161/138"), (some "357/142/9/319/138/324"), (some ⟨2011, 4, 5, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities28, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/0/343/0"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/138"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/204"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/231"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/250"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/278"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/293"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/1"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/0/343/14"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/43"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/55"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/68"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/0/343/82"), none, (some ⟨2010, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "356/141/68/349/138/343/0"), (some "357/143/166/319/138/318"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/138"), (some "357/143/166/319/138/318"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/204"), (some "357/143/166/319/138/318"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/138/343/231"), (some "357/143/166/319/138/318"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/0"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/138"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/204"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "356/141/68/349/204/343/231"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/250"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/264"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/278"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/293"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/306"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/1"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/14"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/30"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/43"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/55"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "356/141/68/349/204/343/68"), (some "357/143/76/319/204/323"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
