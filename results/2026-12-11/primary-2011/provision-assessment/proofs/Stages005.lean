import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"502/134/383/466/130/0/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/404", "467/134/404/501/433", "467/134/404/501/447", "467/134/404/501/30"], []⟩, (some [.scotland]), .remainder⟩,
  ⟨"502/134/383/466/130/0/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/17"], []⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"502/134/241/466/130/0/478", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/447"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"502/134/241/466/130/0/479", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/1"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"502/134/241/466/130/0/480", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/30"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"502/134/383/466/130/0/470/480", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/43/0", "467/134/404/501/43/130"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"502/134/383/466/130/0/470/481", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/43/271"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"502/134/383/466/130/373/464", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["467/134/404/501/43/271"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"502/134/383/466/130/374", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["467/134/404/501/43"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"502/134/383/466/130/0/470/482", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/43/374"], []⟩, (some [.scotland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"502/134/383/466/130/373/468", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["467/134/404/501/43/392"], []⟩, (some [.scotland]), .whole⟩]
private def authorities10 : List StartAuthority := []
private def authorities11 : List StartAuthority := [⟨"502/135/25/466/130/464/480", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["467/134/404/501/54/130/464"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"502/135/25/466/130/464/481", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["467/134/404/501/54/271"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"502/135/25/466/130/464/482", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["467/134/404/501/54/392"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"502/134/383/466/130/0/473", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/69"], []⟩, (some [.scotland]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"502/135/25/466/130/468/480", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["467/134/404/501/95/404/468/481", "467/134/404/501/95/404/468/482"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"502/135/25/466/130/468/481", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["467/134/404/501/95/404/470"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"502/134/241/466/130/0/485", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/106"], []⟩, (some [.scotland]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"502/134/241/466/130/0/486", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/117"], []⟩, (some [.scotland]), .whole⟩]
private def authorities19 : List StartAuthority := [⟨"502/134/383/466/130/130", ⟨2012, 1, 2, by decide +kernel⟩, ⟨["467/134/404/501/131"], []⟩, (some [.scotland]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"502/134/383/466/130/0/475", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/153", "467/134/404/501/177", "467/134/404/501/189"], []⟩, (some [.scotland]), .whole⟩]
private def authorities21 : List StartAuthority := [⟨"502/134/241/466/130/0/487", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/202", "467/134/404/500/496/130"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"502/134/383/466/130/0/477", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/217", "467/134/404/501/230", "467/134/404/501/242", "467/134/404/501/272", "467/134/404/501/287", "467/134/404/501/299"], []⟩, (some [.scotland]), .whole⟩]
private def authorities23 : List StartAuthority := [⟨"502/134/383/466/130/271", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["467/134/404/501/256"], []⟩, (some [.scotland]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"502/134/241/466/130/0/488", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/310"], []⟩, (some [.scotland]), .whole⟩]
private def authorities25 : List StartAuthority := [⟨"502/134/241/466/130/130", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["467/134/404/501/321"], []⟩, (some [.scotland]), .whole⟩]
private def authorities26 : List StartAuthority := [⟨"502/134/383/466/130/0/478", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/332"], []⟩, (some [.scotland]), .whole⟩]
private def authorities27 : List StartAuthority := [⟨"502/134/383/466/130/0/479", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/343"], []⟩, (some [.scotland]), .whole⟩]
private def authorities28 : List StartAuthority := [⟨"502/134/241/466/130/0/490", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/354"], []⟩, (some [.scotland]), .whole⟩]
private def authorities29 : List StartAuthority := [⟨"502/134/241/466/130/0/493", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/365"], []⟩, (some [.scotland]), .whole⟩]
private def authorities30 : List StartAuthority := [⟨"502/134/241/466/130/0/494", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/372"], []⟩, (some [.scotland]), .whole⟩]
private def authorities31 : List StartAuthority := [⟨"502/134/241/466/130/0/497", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/375"], []⟩, (some [.scotland]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"502/134/383/466/130/0/480", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/378"], []⟩, (some [.scotland]), .whole⟩]
private def authorities33 : List StartAuthority := [⟨"502/134/241/466/130/0/487/480", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/500/496/0", "467/134/404/500/495/0"], []⟩, (some [.scotland]), .whole⟩]
private def authorities34 : List StartAuthority := [⟨"502/134/228/466/271", ⟨2011, 7, 7, by decide +kernel⟩, ⟨["467/134/419/501/0", "467/134/419/501/130", "467/134/419/501/271", "467/134/419/501/374", "467/134/419/501/392", "467/134/419/501/404", "467/134/419/501/419", "467/134/419/501/433", "467/134/419/501/447", "467/134/419/501/1", "467/134/419/501/17", "467/134/419/501/30", "467/134/419/501/43", "467/134/419/501/54", "467/134/419/501/69", "467/134/419/501/81", "467/134/419/501/95", "467/134/419/500/0", "467/134/419/500/130"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities35 : List StartAuthority := [⟨"467/134/433/501/310/130", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["467/134/433/501/0/130", "467/134/433/501/30", "467/134/433/501/95", "467/134/433/501/106", "467/134/433/501/117", "467/134/433/501/131", "467/134/433/501/153", "467/134/433/501/164", "467/134/433/501/177", "467/134/433/501/189", "467/134/433/501/230"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/447"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/447"), (some "502/134/241/466/130/0/478"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/1"), (some "502/134/241/466/130/0/479"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/17"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/30"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/30"), (some "502/134/241/466/130/0/480"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/43/0"), (some "502/134/383/466/130/0/470/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/43/130"), (some "502/134/383/466/130/0/470/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/43/271"), (some "502/134/383/466/130/0/470/481"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/43/271"), (some "502/134/383/466/130/373/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/43/271"), (some "502/134/383/466/130/374"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/43/374"), (some "502/134/383/466/130/0/470/482"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/43/392"), (some "502/134/383/466/130/373/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨none, (some "502/135/101/466/130/464"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .targetUnresolved, [], 2),
  (⟨(some "467/134/404/501/54/130/464"), (some "502/135/25/466/130/464/480"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/54/271"), (some "502/135/25/466/130/464/481"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/54/392"), (some "502/135/25/466/130/464/482"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/69"), (some "502/134/383/466/130/0/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/81"), (some "502/135/101/466/130/468"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨none, (some "502/135/101/466/130/470"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .targetUnresolved, [], 1),
  (⟨none, (some "502/135/101/466/130/470"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "467/134/404/501/95/404/468/481"), (some "502/135/25/466/130/468/480"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/95/404/468/482"), (some "502/135/25/466/130/468/480"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/95/404/470"), (some "502/135/25/466/130/468/481"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/106"), (some "502/134/241/466/130/0/485"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/117"), (some "502/134/241/466/130/0/486"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/131"), (some "502/134/383/466/130/130"), (some ⟨2012, 1, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 1, 2, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/153"), (some "502/134/383/466/130/0/475"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/164"), (some "502/135/101/466/130/473"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/404/501/177"), (some "502/134/383/466/130/0/475"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/189"), (some "502/134/383/466/130/0/475"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/202"), (some "502/135/101/466/130/475"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/404/501/202"), (some "502/134/241/466/130/0/487"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/217"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/230"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/242"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/256"), (some "502/134/383/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/272"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/287"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/299"), (some "502/134/383/466/130/0/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/310"), (some "502/134/241/466/130/0/488"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/321"), (some "502/134/241/466/130/130"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2011, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/332"), (some "502/134/383/466/130/0/478"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/343"), (some "502/134/383/466/130/0/479"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities27, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/354"), (some "502/134/241/466/130/0/490"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities28, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/365"), (some "502/134/241/466/130/0/493"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities29, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/372"), (some "502/134/241/466/130/0/494"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities30, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/375"), (some "502/134/241/466/130/0/497"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/378"), (some "502/134/383/466/130/0/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨none, (some "502/135/101/466/130/475"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .targetUnresolved, [], 1),
  (⟨none, (some "502/134/241/466/130/0/487/480"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities33, .targetUnresolved, [], 1),
  (⟨none, (some "502/134/241/466/130/0/487/481"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "467/134/404/501/404/130"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/419/501/0"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/130"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/271"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/374"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/392"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/404"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/419"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/419/501/433"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/447"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/1"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/17"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/30"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/43"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/54"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/69"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/81"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/501/95"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/0"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/130"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/419/500/0/495/271"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/374"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/392"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/404"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/419"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/433"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/0/495/447"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/419/500/130"), (some "502/134/228/466/271"), (some ⟨2011, 7, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "467/134/433/501/0/130"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/95"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/106"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/117"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/433/501/131"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/153"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/164"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/177"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/189"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/202"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/217"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/230"), (some "467/134/433/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/433/501/0/0"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/0/271"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/130"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities10, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/271"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
