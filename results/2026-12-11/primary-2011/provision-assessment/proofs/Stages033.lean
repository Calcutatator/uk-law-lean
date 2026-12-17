import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/54", "491/134/189/501/69", "491/134/189/501/81", "491/134/189/501/95", "491/134/189/501/106", "491/134/189/501/117"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/397"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/399"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/455", "491/134/189/501/457"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/458"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/460"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/18"], []⟩, none, .qualified⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/500/419/495/130"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"492/134/355/466/271/477", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/2"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"492/134/355/466/130", ⟨2011, 12, 1, by decide +kernel⟩, ⟨["491/134/189/501/6"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"492/135/58/466/130/470", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/501/18"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"492/134/355/466/271/478", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/18"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"492/135/58/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/496/271", "491/134/189/501/131", "491/134/189/501/153", "491/134/189/501/164", "491/134/189/501/177", "491/134/189/501/189", "491/134/189/501/202", "491/134/189/501/217", "491/134/189/501/230", "491/134/189/501/242", "491/134/189/501/256", "491/134/189/501/272", "491/134/189/501/287", "491/134/189/501/299", "491/134/189/501/310", "491/134/189/501/321", "491/134/189/500/0", "491/134/189/500/130"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"492/134/355/466/271/470", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/332", "491/134/189/500/271"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"492/134/170/466/271/464", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["491/134/189/501/332", "491/134/189/500/271"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"492/135/158/466/130/488", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/496/404/472/0", "491/134/189/501/403", "491/134/189/501/405", "491/134/189/501/406", "491/134/189/501/407", "491/134/189/501/409", "491/134/189/501/410", "491/134/189/501/411", "491/134/189/501/412", "491/134/189/501/414", "491/134/189/501/416", "491/134/189/501/418", "491/134/189/501/420", "491/134/189/500/374"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"492/135/58/466/130/473", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/500/419/495/374", "491/134/189/500/419/495/404", "491/134/189/500/419/495/433", "491/134/189/500/419/495/447", "491/134/189/500/419/495/1"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"492/134/355/466/271/479", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/500/419/495/419", "491/134/189/500/419/495/43", "491/134/189/500/419/495/54"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"492/135/58/466/130/475", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/500/433/496/130"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"492/134/355/466/271/480", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/500/433/496/0"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities13 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/460"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/2"), (some "492/134/355/466/271/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/6"), (some "492/134/355/466/130"), (some ⟨2011, 12, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/14"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/18"), (some "492/135/58/466/130/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/18"), (some "492/134/355/466/271/478"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/18"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/0/495/0"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/130"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/271"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/374"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/392"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/0/495/404"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/419"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/433"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/447"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/1"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/17"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/30"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/43"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/54"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/69"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/81"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/95"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/0/495/106"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/117"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/131"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/153"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/0/495/164"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/0"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/130"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/271"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/374"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/392"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/404"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/419"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/130/495/433"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/447"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/1"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/17"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/30"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/43"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/54"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/69"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/81"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/95"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/106"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/130/495/117"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/130/495/131"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/271/495/0"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/130"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/271"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/374"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/392"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/404"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/419"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/433"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/447"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities6, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/500/271/495/0"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/130"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/271/495/271"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/374"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/392"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/404"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/419"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/433"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/271/495/447"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/374"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/404/495/392"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/419/495/374"), (some "492/135/58/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/500/419/495/404"), (some "492/135/58/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/433"), (some "492/135/58/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/500/419/495/447"), (some "492/135/58/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/1"), (some "492/135/58/466/130/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/419"), (some "492/134/355/466/271/479"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/43"), (some "492/134/355/466/271/479"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/54"), (some "492/134/355/466/271/479"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/419/495/130"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/433/496/130"), (some "492/135/58/466/130/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/433/496/0"), (some "492/134/355/466/271/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/500/433/496/392"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/0"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/130"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/271"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/374"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/392"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/392"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/404"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/419"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/419"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/433"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
