import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/138/57/466/271/475", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/501/61/0", "489/134/0/501/61/130", "489/134/0/501/61/271/464"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/59/466/130/468", ⟨2012, 6, 1, by decide +kernel⟩, ⟨["489/134/0/501/61/0"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"514/138/57/466/130/464", ⟨2015, 7, 6, by decide +kernel⟩, ⟨["489/134/0/501/61/271/464"], []⟩, (some [.scotland, .northernIreland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"514/135/59/466/130/470", ⟨2012, 6, 1, by decide +kernel⟩, ⟨["489/134/0/501/61/271/464"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"514/135/456/466/130/494", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/58", "489/134/0/501/60", "489/134/0/501/61/271/468", "489/134/0/501/66"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"514/138/57/466/130/468", ⟨2015, 7, 6, by decide +kernel⟩, ⟨["489/134/0/501/63/130"], []⟩, (some [.scotland, .northernIreland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"514/135/456/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/130", "489/134/0/501/177", "489/134/0/501/52", "489/134/0/501/53", "489/134/0/501/64"], []⟩, none, .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"514/134/79/466/130/473", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/500/30/495/0", "489/134/0/500/30/495/130", "489/134/0/500/30/495/404"], []⟩, (some [.wales]), .whole⟩,
  ⟨"514/134/79/466/130/473", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/64"], []⟩, (some [.wales]), .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"514/135/169/466/130/464", ⟨2012, 2, 5, by decide +kernel⟩, ⟨["489/134/0/501/67"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/135/169/466/130/468", ⟨2012, 2, 5, by decide +kernel⟩, ⟨["489/134/0/501/68"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"489/134/0/501/76/0/468", ⟨2011, 2, 9, by decide +kernel⟩, ⟨["489/134/0/496/17", "489/134/0/501/70", "489/134/0/501/71", "489/134/0/501/72", "489/134/0/501/73", "489/134/0/501/74", "489/134/0/501/75", "489/134/0/501/76", "489/134/0/501/77"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"514/135/456/466/130/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/0", "489/134/0/500/374", "489/134/0/500/30"], []⟩, none, .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"514/134/79/466/130/464", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/500/0/495/271", "489/134/0/500/0/495/419", "489/134/0/500/0/495/433", "489/134/0/500/0/495/43", "489/134/0/500/0/495/153"], []⟩, (some [.wales]), .whole⟩,
  ⟨"514/134/79/466/130/464", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/130/130", "489/134/0/501/130/271"], []⟩, (some [.wales]), .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"514/138/57/466/271/477", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/500/130"], []⟩, none, .remainder⟩]
private def authorities15 : List StartAuthority := [⟨"514/135/456/466/130/475", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/130"], ["489/134/0/500/130/495/433/130/464"]⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"514/138/57/466/271/478", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/500/271"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/60"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/61"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨none, (some "514/138/57/466/271/475"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities1, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/501/61/0"), (some "514/135/59/466/130/468"), (some ⟨2012, 6, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/61/130"), (some "514/138/57/466/271/475"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/61/271/464"), (some "514/138/57/466/130/464"), (some ⟨2015, 7, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/61/271/464"), (some "514/135/59/466/130/470"), (some ⟨2012, 6, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/61/271/468"), (some "514/135/456/466/130/494"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/63"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/63/130"), (some "514/138/57/466/130/468"), (some ⟨2015, 7, 6, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/64"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/64"), (some "514/134/79/466/130/473"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/64"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/66"), (some "514/135/456/466/130/494"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/66"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/67"), (some "514/135/169/466/130/464"), (some ⟨2012, 2, 5, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/67"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/68"), (some "514/135/169/466/130/468"), (some ⟨2012, 2, 5, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/68"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/70"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/71"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/72"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/73"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/74"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/75"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/76"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/77"), (some "489/134/0/501/76/0/468"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/0/495/0"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/130"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/374"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/392"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/404"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/447"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/1"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/17"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/30"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/0/495/54"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/69"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/81"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/95"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/106"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/117"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/131"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/271"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/419"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/433"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/43"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/153"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/0/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/1"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/17"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/30"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/0/495/43"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/54"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/69"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/81"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/95"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/106"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/117"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/131"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/0/495/153"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/433/130/464"), (some "514/138/57/466/271/477"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/0"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/130"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities15, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/130/495/271"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/374"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/392"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/404"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/419"), (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨none, (some "514/135/456/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities15, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/130/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/130/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/0"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/271/495/130"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/271"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/419"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/271/495/433"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/447"), (some "514/138/57/466/271/478"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
