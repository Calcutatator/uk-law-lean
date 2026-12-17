import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"502/138/24/466/271", ⟨2015, 5, 13, by decide +kernel⟩, ⟨["467/134/17/501/0", "467/134/17/501/130", "467/134/17/501/271", "467/134/17/501/374", "467/134/17/501/392", "467/134/17/501/404", "467/134/17/501/419", "467/134/17/501/433", "467/134/17/501/447", "467/134/17/501/1", "467/134/17/501/17", "467/134/17/501/30", "467/134/17/501/43", "467/134/17/501/54", "467/134/17/501/69", "467/134/17/501/81", "467/134/17/501/95", "467/134/17/501/106", "467/134/17/501/117", "467/134/17/501/131", "467/134/17/501/153", "467/134/17/501/164", "467/134/17/501/177", "467/134/17/501/189", "467/134/17/501/202", "467/134/17/501/217", "467/134/17/501/230", "467/134/17/501/272", "467/134/17/501/287", "467/134/17/500/0", "467/134/17/500/130"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"502/135/199/466/130", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["467/134/30/496/0", "467/134/30/501/0", "467/134/30/501/130", "467/134/30/501/271", "467/134/30/501/374", "467/134/30/501/392", "467/134/30/501/404", "467/134/30/501/419", "467/134/30/501/433", "467/134/30/501/447", "467/134/30/501/1", "467/134/30/501/17", "467/134/30/501/30", "467/134/30/501/43", "467/134/30/501/54", "467/134/30/496/130", "467/134/30/501/69"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"502/135/153/466/130", ⟨2012, 2, 24, by decide +kernel⟩, ⟨["467/134/30/501/0/374", "467/134/30/501/0/392", "467/134/30/501/0/404", "467/134/30/501/130", "467/134/30/501/271", "467/134/30/501/433/0", "467/134/30/501/433/130", "467/134/30/501/43"], []⟩, (some [.scotland]), .whole⟩,
  ⟨"502/135/153/466/130", ⟨2012, 2, 24, by decide +kernel⟩, ⟨["467/134/30/500"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"502/138/306/466/130/130/464", ⟨2015, 9, 22, by decide +kernel⟩, ⟨["467/134/54/501/332/0"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"502/138/306/466/130/271", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["467/134/54/501/332/130", "467/134/54/501/332/392", "467/134/54/501/332/404", "467/134/54/501/332/419"], []⟩, (some [.scotland]), .whole⟩,
  ⟨"502/138/306/466/130/271", ⟨2015, 12, 1, by decide +kernel⟩, ⟨["467/134/54/501/332/374"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"502/138/306/466/130/130/468", ⟨2015, 9, 22, by decide +kernel⟩, ⟨["467/134/54/501/332/374"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"502/138/306/466/130/130/470", ⟨2015, 9, 22, by decide +kernel⟩, ⟨["467/134/54/501/332/433"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"502/136/436/466/130/130", ⟨2013, 6, 1, by decide +kernel⟩, ⟨["467/134/54/501/404"], []⟩, (some [.scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"502/136/117/466/130", ⟨2013, 5, 1, by decide +kernel⟩, ⟨["467/134/54/501/310"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"502/135/226/466/130", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["467/134/54/501/299"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"502/135/70/466/130/0", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["467/134/54/501/0"], []⟩, (some [.scotland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"502/135/70/466/130/130", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["467/134/54/501/374/464"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"502/134/335/466/130", ⟨2011, 11, 28, by decide +kernel⟩, ⟨["467/134/69/501/0", "467/134/69/501/130", "467/134/69/501/271", "467/134/69/501/374", "467/134/69/501/392", "467/134/69/501/404", "467/134/69/501/419", "467/134/69/501/433", "467/134/69/501/447", "467/134/69/501/1", "467/134/69/501/17", "467/134/69/501/30", "467/134/69/501/43", "467/134/69/501/54", "467/134/69/501/69", "467/134/69/501/81", "467/134/69/501/95", "467/134/69/501/106"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/500/0/495/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/0/495/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/374"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/392"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/130/495/404"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/0/0"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/0/130"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/0/271"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/131"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/501/153"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/164"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/217"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/230"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/287"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/500/0/495/0"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/500/0/495/130"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/500/0/495/271"), none, (some ⟨2013, 6, 8, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨none, (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .targetUnresolved, [], 1),
  (⟨(some "467/134/30/501/0/374"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/0/392"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/0/404"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/30/501/130"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/271"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/374"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/392"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/404"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/419"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/433/0"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/433/130"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/433/271"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/433/374"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/433/392"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/433/404"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/30/501/447"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/1"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/17"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/30"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/43"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 2, 24, by decide +kernel⟩], 1),
  (⟨(some "467/134/30/501/54"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/501/69"), (some "502/135/199/466/130"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/30/500"), (some "502/135/153/466/130"), (some ⟨2012, 2, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/332/0"), (some "502/138/306/466/130/130/464"), (some ⟨2015, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 9, 22, by decide +kernel⟩], 1),
  (⟨none, (some "502/138/306/466/130/271"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .targetUnresolved, [], 1),
  (⟨(some "467/134/54/501/332/374"), (some "502/138/306/466/130/130/468"), (some ⟨2015, 9, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/332/374"), (some "502/138/306/466/130/271"), (some ⟨2015, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities5, .remainderStartAgrees, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/54/501/332/433"), (some "502/138/306/466/130/130/470"), (some ⟨2015, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 9, 22, by decide +kernel⟩], 1),
  (⟨(some "467/134/54/501/271"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/392"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/404"), (some "502/136/436/466/130/130"), (some ⟨2013, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/433"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/447"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/17"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/30"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/130"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/271"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/374"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/54/500/495/392"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/404"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/419"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/500/495/433"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/310"), (some "502/136/117/466/130"), (some ⟨2013, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/299/0"), (some "502/135/226/466/130"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/299/271"), (some "502/135/226/466/130"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/299/374"), (some "502/135/226/466/130"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/299/130"), (some "502/135/226/466/130"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "467/134/54/501/0"), (some "502/135/70/466/130/0"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/54/501/374/464"), (some "502/135/70/466/130/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities12, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/54/501/43/130"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/54/501/43/374"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/43/392"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/95"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/117"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/256"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/299/130"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/130"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/374/464"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/374/468"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/419"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/1"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/43/0"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/54/501/43/271"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/43/404"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/54"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/69"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/81"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/310"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/321"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/343"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/54/501/354"), none, (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/69/501/0"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/130"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/271"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
