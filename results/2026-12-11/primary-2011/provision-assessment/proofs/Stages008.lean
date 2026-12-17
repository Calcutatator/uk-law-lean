import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"502/134/239/466/130/464", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/1/496/0", "467/134/1/501/0", "467/134/1/501/130", "467/134/1/501/271", "467/134/1/501/374", "467/134/1/501/392", "467/134/1/501/404", "467/134/1/501/419", "467/134/1/501/433", "467/134/1/501/447"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"502/134/239/466/130/468", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/1/496/130", "467/134/1/501/1", "467/134/1/501/17", "467/134/1/501/30", "467/134/1/501/43", "467/134/1/501/54", "467/134/1/501/69", "467/134/1/501/81", "467/134/1/501/95", "467/134/1/501/106", "467/134/1/501/117"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"502/138/24/466/271", ⟨2015, 5, 13, by decide +kernel⟩, ⟨["467/134/17/501/0", "467/134/17/501/130", "467/134/17/501/271", "467/134/17/501/374", "467/134/17/501/392", "467/134/17/501/404", "467/134/17/501/419", "467/134/17/501/433", "467/134/17/501/447", "467/134/17/501/1", "467/134/17/501/17", "467/134/17/501/30", "467/134/17/501/43", "467/134/17/501/54", "467/134/17/501/69", "467/134/17/501/81", "467/134/17/501/95", "467/134/17/501/106", "467/134/17/501/117", "467/134/17/501/131", "467/134/17/501/153", "467/134/17/501/164", "467/134/17/501/177", "467/134/17/501/189", "467/134/17/501/202", "467/134/17/501/217", "467/134/17/501/230", "467/134/17/501/272", "467/134/17/501/287", "467/134/17/500/0", "467/134/17/500/130"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/454/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/454/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/454/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/454/374"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/455"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/457"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/458/130/464"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/460/0/464"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/2"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/4"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/5"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/6"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/7"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/8"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/9"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/11"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/12"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/14"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/18/130"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/19"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/20/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/20/130"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/20/271"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/20/374"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/447/501/20/392"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/22"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/500"), none, (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/447/501/392/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/1/501/0"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/130"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/271"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/374"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/392"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/404"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/419"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/1/501/433"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/447"), (some "502/134/239/466/130/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/1"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/17"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/30"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/43"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/54"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/69"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/81"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/95"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/106"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "467/134/1/501/117"), (some "502/134/239/466/130/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/501/0/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/0/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/0/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/374"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/392"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/404"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/374/419"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/501/374/433"), none, (some ⟨2015, 3, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/374/433"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/392"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/404"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/419"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/433"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/447"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/1"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/17"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/30"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/43"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/54"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/501/69"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/81"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/95"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/106/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/106/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/106/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/106/374"), none, (some ⟨2015, 3, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/106/374"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/117/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/117/130"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/117/271"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/117/374"), none, (some ⟨2015, 3, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/17/501/117/374"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/153"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/164"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/177"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/189"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/202"), none, (some ⟨2015, 3, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/17/501/202"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/217"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/230"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/272"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/501/287"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/17/500/0/495/0"), (some "502/138/24/466/271"), (some ⟨2015, 5, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
