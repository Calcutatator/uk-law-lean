import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"502/134/335/466/130", ⟨2011, 11, 28, by decide +kernel⟩, ⟨["467/134/69/501/0", "467/134/69/501/130", "467/134/69/501/271", "467/134/69/501/374", "467/134/69/501/392", "467/134/69/501/404", "467/134/69/501/419", "467/134/69/501/433", "467/134/69/501/447", "467/134/69/501/1", "467/134/69/501/17", "467/134/69/501/30", "467/134/69/501/43", "467/134/69/501/54", "467/134/69/501/69", "467/134/69/501/81", "467/134/69/501/95", "467/134/69/501/106"], []⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"502/134/349/466/271", ⟨2011, 11, 28, by decide +kernel⟩, ⟨["467/134/81/501/0", "467/134/81/501/130", "467/134/81/501/271", "467/134/81/501/374", "467/134/81/501/392", "467/134/81/501/404", "467/134/81/501/419", "467/134/81/501/433", "467/134/81/501/447", "467/134/81/501/1", "467/134/81/501/17", "467/134/81/501/30", "467/134/81/501/43", "467/134/81/501/54", "467/134/81/501/69", "467/134/81/501/81", "467/134/81/500"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/456/466/130/485", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/392", "489/134/0/500/404", "489/134/0/500/419", "489/134/0/500/433", "489/134/0/500/447"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"489/134/0/501/76/0/464", ⟨2011, 2, 9, by decide +kernel⟩, ⟨["489/134/0/496/0", "489/134/0/501/0"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := []
private def authorities5 : List StartAuthority := [⟨"514/135/456/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/130", "489/134/0/501/177", "489/134/0/501/52", "489/134/0/501/53", "489/134/0/501/64"], []⟩, none, .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"514/134/79/466/130/464", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/500/0/495/271", "489/134/0/500/0/495/419", "489/134/0/500/0/495/433", "489/134/0/500/0/495/43", "489/134/0/500/0/495/153"], []⟩, (some [.wales]), .whole⟩,
  ⟨"514/134/79/466/130/464", ⟨2011, 6, 28, by decide +kernel⟩, ⟨["489/134/0/501/130/130", "489/134/0/501/130/271"], []⟩, (some [.wales]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"514/135/456/466/130/470", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/271", "489/134/0/501/392", "489/134/0/501/404"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"514/135/59/466/130/464", ⟨2012, 6, 1, by decide +kernel⟩, ⟨["489/134/0/501/374", "489/134/0/501/17"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/135/456/466/130/473", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/419"], ["489/134/0/501/419/130", "489/134/0/501/419/404", "489/134/0/501/419/271/468", "489/134/0/501/419/374", "489/134/0/501/419/433", "489/134/0/501/419/1"]⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/138/57/466/271/464", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/496/130", "489/134/0/501/130", "489/134/0/501/271", "489/134/0/501/374", "489/134/0/501/392", "489/134/0/501/404", "489/134/0/501/419", "489/134/0/501/433", "489/134/0/501/447", "489/134/0/501/1", "489/134/0/501/17", "489/134/0/501/30", "489/134/0/501/43", "489/134/0/501/54", "489/134/0/501/69", "489/134/0/501/81", "489/134/0/501/95", "489/134/0/501/106", "489/134/0/501/117", "489/134/0/501/131", "489/134/0/501/153", "489/134/0/501/164"], []⟩, none, .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"514/135/456/466/130/477", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/433", "489/134/0/501/447", "489/134/0/501/1", "489/134/0/501/30", "489/134/0/501/43", "489/134/0/501/54", "489/134/0/501/69"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/69/501/374"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/392"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/404"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/419"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/433"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/447"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/1"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/17"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/30"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/43"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/54"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/69"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/69/501/81"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/95"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/69/501/106"), (some "502/134/335/466/130"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "467/134/81/501/0"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/130"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/271"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/374"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/392"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/404"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/419"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/433"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/447"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/81/501/1"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/17"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/30"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/43"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "467/134/81/501/54"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/69"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/501/81"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/0"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/130"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/271"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/374"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/392"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/81/500/495/404"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/419"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/433"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/447"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/1"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/17"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/30"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/43"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/54"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/69"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/81"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/95"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/81/500/495/106"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/117"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/131"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/153"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/164"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/177"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/189"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/202"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/217"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/230"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/242"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/256"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/81/500/495/272"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/287"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/299"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/310"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "467/134/81/500/495/321"), (some "502/134/349/466/271"), (some ⟨2011, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "489/134/0/500/404"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/0"), (some "489/134/0/501/76/0/464"), (some ⟨2011, 2, 9, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 2, 9, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/130/0"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/130/374"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/130/130"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/130/271"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/130/130"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/130/271"), (some "514/134/79/466/130/464"), (some ⟨2011, 6, 28, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/271"), (some "514/135/456/466/130/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/374"), (some "514/135/59/466/130/464"), (some ⟨2012, 6, 1, by decide +kernel⟩), none, .whole⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/392"), (some "514/135/456/466/130/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/404"), (some "514/135/456/466/130/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨none, (some "514/135/456/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .targetUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/419/130"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/419/404"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/419/130"), (some "514/135/456/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/419/404"), (some "514/135/456/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨none, (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/501/433"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/447"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/1"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/1"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities4, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/17"), (some "514/135/59/466/130/464"), (some ⟨2012, 6, 1, by decide +kernel⟩), none, .whole⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
