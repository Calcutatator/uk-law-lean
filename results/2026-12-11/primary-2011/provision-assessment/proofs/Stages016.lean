import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"514/136/293/466/130/486", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/500/17"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"514/135/456/466/130/487", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/17/495/447", "489/134/0/500/17/495/106"], []⟩, none, .whole⟩,
  ⟨"514/135/456/466/130/487", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/31/374"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := []
private def authorities3 : List StartAuthority := [⟨"514/135/456/466/130/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/0", "489/134/0/500/374", "489/134/0/500/30"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"514/134/79/466/130/473", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/500/30/495/0", "489/134/0/500/30/495/130", "489/134/0/500/30/495/404"], []⟩, (some [.wales]), .whole⟩,
  ⟨"514/134/79/466/130/473", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/64"], []⟩, (some [.wales]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"489/134/130/501/17", ⟨2011, 5, 16, by decide +kernel⟩, ⟨["489/134/130"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"489/134/271/501/447/130/468", ⟨2011, 4, 8, by decide +kernel⟩, ⟨["489/134/271/501/404", "489/134/271/501/419", "489/134/271/501/433"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"489/134/271/501/447/130/470", ⟨2011, 4, 8, by decide +kernel⟩, ⟨["489/134/271/501/447"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"514/137/387/466/130/464", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["489/134/374/501/374"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/134/134/466/130/464", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/0", "489/134/374/501/130", "489/134/374/501/271"], []⟩, (some [.wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/135/28/466/130/0/464", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/392", "489/134/374/501/404", "489/134/374/501/419"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"514/135/28/466/130/0/468", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/433", "489/134/374/501/447", "489/134/374/501/1", "489/134/374/501/17", "489/134/374/501/30", "489/134/374/501/43", "489/134/374/501/54", "489/134/374/501/69", "489/134/374/501/81", "489/134/374/501/95", "489/134/374/501/106", "489/134/374/501/117", "489/134/374/501/131", "489/134/374/501/153", "489/134/374/501/164"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/17/495/81"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/95"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/447"), (some "514/135/456/466/130/487"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/106"), (some "514/135/456/466/130/487"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/17/495/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/1"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/17"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/30"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/43"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/54"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/69"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/81"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/95"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/106"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/271"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/374"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/30/495/392"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/0"), (some "514/134/79/466/130/473"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/130"), (some "514/134/79/466/130/473"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/404"), (some "514/134/79/466/130/473"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/30/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/130/501/0"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/130"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/130/501/271"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/374"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/392"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/404"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/419"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/433"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/447"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/1"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/17"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨(some "489/134/130/501/30"), (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2011, 5, 16, by decide +kernel⟩], 1),
  (⟨none, (some "489/134/130/501/17"), (some ⟨2011, 5, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .targetUnresolved, [], 3),
  (⟨(some "489/134/271/501/0/374"), (some "489/134/271/501/447/130/464"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/271/501/130"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/501/271/0"), (some "489/134/271/501/447/130/464"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/271/130"), (some "489/134/271/501/447/130/464"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/374"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/501/392"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/501/404"), (some "489/134/271/501/447/130/468"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "489/134/271/501/419"), (some "489/134/271/501/447/130/468"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "489/134/271/501/433"), (some "489/134/271/501/447/130/468"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "489/134/271/501/447"), (some "489/134/271/501/447/130/470"), (some ⟨2011, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "489/134/271/500/0/495/0"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/130"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/271"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/271/500/0/495/374"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/392"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/404"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/419"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/433"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/447"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/0/495/1"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/130/495/0"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/500/130/495/130"), (some "489/134/271/501/447/271"), none, (some [.england, .wales]), .whole⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/271/501/0/0"), none, (some ⟨2014, 4, 30, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/130"), none, (some ⟨2014, 4, 30, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/271"), none, (some ⟨2014, 4, 30, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/271/501/0/0"), none, (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/130"), none, (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/271"), none, (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/374"), none, (some ⟨2014, 4, 30, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/374"), none, (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/392"), none, (some ⟨2014, 4, 30, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/271/501/0/392"), none, (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/374/501/374"), (some "514/137/387/466/130/464"), (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2014, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/0"), (some "514/134/134/466/130/464"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/0"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/130"), (some "514/134/134/466/130/464"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/130"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/271"), (some "514/134/134/466/130/464"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/271"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/392"), (some "514/135/28/466/130/0/464"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/392"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/404"), (some "514/135/28/466/130/0/464"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/404"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/419"), (some "514/135/28/466/130/0/464"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/419"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/433"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/433"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/447"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/447"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
