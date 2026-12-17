import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"502/138/292/466/130/464", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/106"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"502/138/292/466/130/468", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/117"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"502/138/292/466/130/470", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/131"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"502/138/292/466/130/473", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/153"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"502/138/292/466/130/475", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/164/0", "467/134/447/501/164/130", "467/134/447/501/164/271"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"502/138/292/466/130/477", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/177/0", "467/134/447/501/177/130", "467/134/447/501/177/271", "467/134/447/501/177/374", "467/134/447/501/177/392", "467/134/447/501/177/404", "467/134/447/501/177/419"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"502/138/292/466/130/478", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/189/0", "467/134/447/501/189/130", "467/134/447/501/189/271", "467/134/447/501/189/374", "467/134/447/501/189/392", "467/134/447/501/189/404"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"502/138/292/466/130/479", ⟨2015, 10, 1, by decide +kernel⟩, ⟨["467/134/447/501/217/0"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/433/501/271"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/374"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/392"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/404"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/419"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/419"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/433"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/447"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/1/0"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/1/130"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/1/271"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/1/374"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/433/501/1/392"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/17"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/30"), (some "467/134/443/501/310/130"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/43"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/43"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/54"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/69"), none, (some ⟨2011, 9, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/433/501/81"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/392/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/392/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/392/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/392/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/404"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/433"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/447"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/1/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/1/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/1/130"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/17/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/17/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/17/271"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/30"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/43"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/43"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/54"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/130"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/271"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/69/374"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 5),
  (⟨(some "467/134/447/501/81/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/81/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/95"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/106"), (some "502/138/292/466/130/464"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/117"), (some "502/138/292/466/130/468"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/131"), (some "502/138/292/466/130/470"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/153"), (some "502/138/292/466/130/473"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/164/0"), (some "502/138/292/466/130/475"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/164/130"), (some "502/138/292/466/130/475"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/164/271"), (some "502/138/292/466/130/475"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/164/374"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/177/0"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/130"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/271"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/374"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/177/392"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/404"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/419"), (some "502/138/292/466/130/477"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/177/433"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/189/0"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/130"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/271"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/374"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/392"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/404"), (some "502/138/292/466/130/478"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/189/419"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/202"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/217/0"), (some "502/138/292/466/130/479"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2015, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/447/501/217/130"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/230/464"), (some "502/138/382/466/130"), (some ⟨2015, 2, 20, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/230/464"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/230/468"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/392"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/242/419"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/242/433"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/256"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/272/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/272/130"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/287/0/464"), (some "502/138/382/466/130"), (some ⟨2015, 2, 20, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "467/134/447/501/287/0/470"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/287/0/473"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/287/0/475"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/287/0/477"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/287/0/478"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/299/374/468"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
