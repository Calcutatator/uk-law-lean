import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"502/135/332/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["467/134/392/501/0", "467/134/392/501/130", "467/134/392/501/271", "467/134/392/501/374", "467/134/392/501/392", "467/134/392/501/404", "467/134/392/501/419", "467/134/392/501/54", "467/134/392/501/69", "467/134/392/501/81", "467/134/392/501/95", "467/134/392/501/106", "467/134/392/501/117", "467/134/392/501/131", "467/134/392/501/153", "467/134/392/501/177", "467/134/392/500"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"502/135/332/466/130/468", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["467/134/392/501/433", "467/134/392/501/447", "467/134/392/501/1", "467/134/392/501/17", "467/134/392/501/30", "467/134/392/501/43"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"502/134/241/466/130/0/464", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/130"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"502/134/241/466/130/0/468", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/271"], []⟩, (some [.scotland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"502/134/383/466/130/0/464", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/374"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"502/134/241/466/130/0/470", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/392"], []⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"502/134/383/466/130/0/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/404", "467/134/404/501/433", "467/134/404/501/447", "467/134/404/501/30"], []⟩, (some [.scotland]), .remainder⟩,
  ⟨"502/134/383/466/130/0/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["467/134/404/501/17"], []⟩, (some [.scotland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"502/134/241/466/130/0/473", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/404/130", "467/134/404/501/404/392"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"502/134/241/466/130/0/475", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/419"], []⟩, (some [.scotland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"502/134/241/466/130/0/477", ⟨2011, 6, 29, by decide +kernel⟩, ⟨["467/134/404/501/433"], []⟩, (some [.scotland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/130/500/419/496/0"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/419/496/130"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/433/496/0"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/433/496/130"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/447/496/0"), none, (some ⟨2011, 2, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/447/496/130"), none, (some ⟨2011, 2, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/1"), none, (some ⟨2011, 2, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/130/500/17"), none, (some ⟨2011, 3, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/0"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/130"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/271"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/374"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/271/501/392"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/404"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/404"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/419"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/433"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/447"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/1"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/17"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/30"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/43"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/54"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/69"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/271/501/69"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/81"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/95"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/106"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/117"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/131"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/131"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/153"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/164"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/177"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/177"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/189"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/271/501/189"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/202"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/217"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/217"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/230"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/242"), none, (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/256/0"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/271/501/272"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/392/501/0"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/130"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/271"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/374"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/392/501/392"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/404"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/419"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/433"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/447"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/1"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/17"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/30"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/43"), (some "502/135/332/466/130/468"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/392/501/54"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/69"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/81"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/392/501/95"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/106"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/117"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/131"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/153"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/501/177"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/0"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/130"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/271"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/374"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/392"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/404"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/392/500/495/419"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/433"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/447"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/1"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/17"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/30"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/43"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/54"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/69"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/81"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/95"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/392/500/495/106"), (some "502/135/332/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/404/501/130"), (some "502/134/241/466/130/0/464"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/271"), (some "502/134/241/466/130/0/468"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/374"), (some "502/134/383/466/130/0/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/392"), (some "502/134/241/466/130/0/470"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/404/0"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/404/271"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/404/374"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/404/130"), (some "502/134/241/466/130/0/473"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/404/392"), (some "502/134/241/466/130/0/473"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "467/134/404/501/419"), (some "502/134/241/466/130/0/475"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2011, 6, 29, by decide +kernel⟩], 1),
  (⟨(some "467/134/404/501/433"), (some "502/134/383/466/130/0/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities7, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/404/501/433"), (some "502/134/241/466/130/0/477"), (some ⟨2011, 6, 29, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
