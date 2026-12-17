import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/138/57/466/271/470", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/501/421", "489/134/0/501/422", "489/134/0/501/424", "489/134/0/501/425", "489/134/0/501/426", "489/134/0/501/427", "489/134/0/501/428", "489/134/0/501/429", "489/134/0/501/431", "489/134/0/501/434", "489/134/0/501/435", "489/134/0/501/436", "489/134/0/501/437", "489/134/0/501/438", "489/134/0/501/439", "489/134/0/501/440", "489/134/0/501/441", "489/134/0/501/443", "489/134/0/501/445", "489/134/0/501/448", "489/134/0/501/449", "489/134/0/501/450", "489/134/0/501/452", "489/134/0/501/453", "489/134/0/501/454", "489/134/0/501/455", "489/134/0/501/457", "489/134/0/501/458", "489/134/0/501/460", "489/134/0/501/2", "489/134/0/501/4", "489/134/0/501/5", "489/134/0/501/6", "489/134/0/501/7", "489/134/0/501/8", "489/134/0/501/9", "489/134/0/501/11", "489/134/0/501/14", "489/134/0/501/18"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"514/138/459/466/130", ⟨2015, 3, 25, by decide +kernel⟩, ⟨["489/134/0/501/12"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"514/135/456/466/130/486", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/496/404", "489/134/0/501/19", "489/134/0/501/20", "489/134/0/501/22", "489/134/0/501/23", "489/134/0/501/24", "489/134/0/501/25", "489/134/0/501/26", "489/134/0/501/27", "489/134/0/501/29"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"514/138/33/466/130", ⟨2015, 4, 30, by decide +kernel⟩, ⟨["489/134/0/496/419", "489/134/0/501/31", "489/134/0/501/32", "489/134/0/501/34", "489/134/0/501/35", "489/134/0/501/37", "489/134/0/501/38", "489/134/0/501/39", "489/134/0/501/40", "489/134/0/501/41", "489/134/0/501/42", "489/134/0/501/44", "489/134/0/501/45", "489/134/0/501/46", "489/134/0/501/47"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"514/136/293/466/130/470", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/31/374"], []⟩, none, .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"514/135/456/466/130/487", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/17/495/447", "489/134/0/500/17/495/106"], []⟩, none, .whole⟩,
  ⟨"514/135/456/466/130/487", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/31/374"], []⟩, none, .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"514/136/293/466/130/473", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/35"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"514/136/293/466/130/475", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/37"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/136/293/466/130/477", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/38"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/136/293/466/130/478", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/40"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"514/136/293/466/130/479", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/41"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"514/136/293/466/130/480", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/45"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"514/136/293/466/130/485", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/501/47"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"514/135/456/466/130/488", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/48", "489/134/0/501/49", "489/134/0/501/50", "489/134/0/501/51"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"514/135/456/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/130", "489/134/0/501/177", "489/134/0/501/52", "489/134/0/501/53", "489/134/0/501/64"], []⟩, none, .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"514/134/79/466/130/468", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/52"], []⟩, (some [.wales]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"514/134/79/466/130/470", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/53"], []⟩, (some [.wales]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"514/135/456/466/130/490", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/55"], ["489/134/0/501/55/0/470", "489/134/0/501/55/0/473", "489/134/0/501/55/0/475"]⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"514/138/57/466/271/475", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/501/61/0", "489/134/0/501/61/130", "489/134/0/501/61/271/464"], []⟩, none, .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"514/138/57/466/271/473", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/496/433", "489/134/0/501/48", "489/134/0/501/49", "489/134/0/501/50", "489/134/0/501/51", "489/134/0/501/52", "489/134/0/501/53", "489/134/0/501/55", "489/134/0/501/56", "489/134/0/501/58"], []⟩, none, .remainder⟩]
private def authorities21 : List StartAuthority := [⟨"514/135/456/466/130/493", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/56"], []⟩, none, .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"514/135/456/466/130/494", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/58", "489/134/0/501/60", "489/134/0/501/61/271/468", "489/134/0/501/66"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/4"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/5"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/5"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/6"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/6"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/7"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/7"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/8"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/8"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/9"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/9"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/11"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/11"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/12"), (some "514/138/459/466/130"), (some ⟨2015, 3, 25, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/12"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/14"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/14"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/18"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/18"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/19"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/19"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/20"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/20"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/22"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/22"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/23"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/23"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/24"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/24"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/25"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/25"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/26"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/26"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/27"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/27"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/29"), (some "514/135/456/466/130/486"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/29"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/31"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/31/0"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/31/130"), none, (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/31/271"), none, (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/31/374"), (some "514/136/293/466/130/470"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .remainder⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/31/374"), (some "514/135/456/466/130/487"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/32"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/32"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/34"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/34"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/35"), (some "514/136/293/466/130/473"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/35"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/37"), (some "514/136/293/466/130/475"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/37"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/38"), (some "514/136/293/466/130/477"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/38"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/39"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/39"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/40"), (some "514/136/293/466/130/478"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/40"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/41"), (some "514/136/293/466/130/479"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/41"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/42"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/42"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/44"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/44"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/45"), (some "514/136/293/466/130/480"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/45"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/46"), (some "514/138/33/466/130"), (some ⟨2015, 4, 30, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/501/46"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/47"), (some "514/136/293/466/130/485"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .whole⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/47"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/48"), (some "514/135/456/466/130/488"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/48"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/49"), (some "514/135/456/466/130/488"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities14, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/49"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/50"), (some "514/135/456/466/130/488"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/50"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/51"), (some "514/135/456/466/130/488"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/51"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/52"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/52"), (some "514/134/79/466/130/468"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/52"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/53"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/53"), (some "514/134/79/466/130/470"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .whole⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/53"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/55"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "514/135/456/466/130/490"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities18, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/501/55/0/470"), (some "514/138/57/466/271/475"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/55/0/473"), (some "514/138/57/466/271/473"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/55/0/475"), (some "514/138/57/466/271/473"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/55/0/473"), (some "514/135/456/466/130/490"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/55/0/475"), (some "514/135/456/466/130/490"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/56"), (some "514/138/57/466/271/475"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/56"), (some "514/135/456/466/130/493"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/56"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/58"), (some "514/135/456/466/130/494"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/58"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/60"), (some "514/135/456/466/130/494"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
