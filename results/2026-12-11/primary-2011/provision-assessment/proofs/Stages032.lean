import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/140/404/466/130", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["491/134/189/501/30"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"492/135/158/466/130/464", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/0/0"], ["491/134/189/501/0/0/475"]⟩, (some [.northernIreland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"492/135/158/466/130/468", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/0/130"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"492/135/158/466/130/473", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/130"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"492/135/158/466/130/475", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/271"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"492/135/158/466/130/477", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/374"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"492/139/381/466/130/464", ⟨2016, 12, 8, by decide +kernel⟩, ⟨["491/134/189/501/392/0/464"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"492/135/158/466/130/478", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/392/0"], ["491/134/189/501/392/0/464"]⟩, (some [.northernIreland]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"492/139/381/466/130/468", ⟨2016, 12, 8, by decide +kernel⟩, ⟨["491/134/189/501/392/374"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"492/135/158/466/130/480", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/392/374"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"492/139/381/466/130/470", ⟨2016, 12, 8, by decide +kernel⟩, ⟨["491/134/189/501/392/392"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"492/139/381/466/130/473", ⟨2016, 12, 8, by decide +kernel⟩, ⟨["491/134/189/501/392/404"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"492/135/158/466/130/485", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/404/0"], ["491/134/189/501/404/0/470"]⟩, (some [.northernIreland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"492/139/381/466/130/475", ⟨2016, 12, 8, by decide +kernel⟩, ⟨["491/134/189/501/404/130"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"492/135/158/466/130/486", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/501/404/130"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"492/134/355/466/271/464", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/419", "491/134/189/501/433", "491/134/189/501/447", "491/134/189/501/1", "491/134/189/501/17"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"492/138/78/466/130", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["491/134/189/501/30"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities18 : List StartAuthority := [⟨"492/136/207/466/130", ⟨2013, 11, 11, by decide +kernel⟩, ⟨["491/134/189/501/30"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"492/136/38/466/130", ⟨2013, 5, 10, by decide +kernel⟩, ⟨["491/134/189/501/30"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"492/134/355/466/271/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/43"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/54", "491/134/189/501/69", "491/134/189/501/81", "491/134/189/501/95", "491/134/189/501/106", "491/134/189/501/117"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/397"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/399"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/455", "491/134/189/501/457"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/458"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/460"], []⟩, none, .whole⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/501/18"], []⟩, none, .qualified⟩,
  ⟨"492/134/170/466/130", ⟨2011, 7, 5, by decide +kernel⟩, ⟨["491/134/189/500/419/495/130"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"492/135/58/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/496/271", "491/134/189/501/131", "491/134/189/501/153", "491/134/189/501/164", "491/134/189/501/177", "491/134/189/501/189", "491/134/189/501/202", "491/134/189/501/217", "491/134/189/501/230", "491/134/189/501/242", "491/134/189/501/256", "491/134/189/501/272", "491/134/189/501/287", "491/134/189/501/299", "491/134/189/501/310", "491/134/189/501/321", "491/134/189/500/0", "491/134/189/500/130"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities23 : List StartAuthority := [⟨"492/134/355/466/271/470", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/332", "491/134/189/500/271"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities24 : List StartAuthority := [⟨"492/134/170/466/271/464", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["491/134/189/501/332", "491/134/189/500/271"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"492/134/170/466/271/468", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["491/134/189/496/374/472/130", "491/134/189/501/343", "491/134/189/501/354", "491/134/189/501/365", "491/134/189/501/372"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities26 : List StartAuthority := [⟨"492/134/170/466/271/470", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["491/134/189/501/375"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"492/134/355/466/271/473", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/496/374/472/374", "491/134/189/501/378", "491/134/189/501/380", "491/134/189/501/382", "491/134/189/501/384", "491/134/189/501/386", "491/134/189/501/388", "491/134/189/501/389", "491/134/189/501/390", "491/134/189/501/391"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities28 : List StartAuthority := [⟨"492/134/355/466/271/475", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["491/134/189/501/393"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities29 : List StartAuthority := [⟨"492/134/170/466/271/473", ⟨2011, 8, 1, by decide +kernel⟩, ⟨["491/134/189/501/393"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities30 : List StartAuthority := [⟨"492/135/158/466/130/488", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["491/134/189/496/404/472/0", "491/134/189/501/403", "491/134/189/501/405", "491/134/189/501/406", "491/134/189/501/407", "491/134/189/501/409", "491/134/189/501/410", "491/134/189/501/411", "491/134/189/501/412", "491/134/189/501/414", "491/134/189/501/416", "491/134/189/501/418", "491/134/189/501/420", "491/134/189/500/374"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities31 : List StartAuthority := [⟨"492/135/58/466/130/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/189/501/435"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"492/135/385/466/130/464", ⟨2013, 1, 7, by decide +kernel⟩, ⟨["491/134/189/501/436"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities33 : List StartAuthority := [⟨"492/135/158/466/271/464", ⟨2012, 6, 11, by decide +kernel⟩, ⟨["491/134/189/501/437/0", "491/134/189/501/437/271"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities34 : List StartAuthority := [⟨"492/135/385/466/130/468", ⟨2013, 1, 7, by decide +kernel⟩, ⟨["491/134/189/501/440"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities35 : List StartAuthority := [⟨"492/135/158/466/374", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["491/134/189/501/448/130"], []⟩, none, .whole⟩]
private def authorities36 : List StartAuthority := [⟨"492/135/158/466/271/468", ⟨2012, 6, 11, by decide +kernel⟩, ⟨["491/134/189/501/449"], []⟩, (some [.northernIreland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/177/500/271/495/81"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/374/496/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/374/496/130"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/374/496/271"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/374/496/374"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/374/496/392"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/189/501/30"), (some "492/140/404/466/130"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/0/0/464"), (some "492/135/158/466/130/464"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/0/130"), (some "492/135/158/466/130/468"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/130"), (some "492/135/158/466/130/473"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/271"), (some "492/135/158/466/130/475"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/374"), (some "492/135/158/466/130/477"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/392/0/464"), (some "492/139/381/466/130/464"), (some ⟨2016, 12, 8, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2016, 12, 8, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/392/0/468"), (some "492/135/158/466/130/478"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/392/0/470"), (some "492/135/158/466/130/478"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 6, 6, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/392/374"), (some "492/139/381/466/130/468"), (some ⟨2016, 12, 8, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/392/374"), (some "492/135/158/466/130/480"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/392/392"), (some "492/139/381/466/130/470"), (some ⟨2016, 12, 8, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2016, 12, 8, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/392/404"), (some "492/139/381/466/130/473"), (some ⟨2016, 12, 8, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2016, 12, 8, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/404/0/464"), (some "492/135/158/466/130/485"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/404/0/468"), (some "492/135/158/466/130/485"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/404/0/473"), (some "492/135/158/466/130/485"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/404/130"), (some "492/139/381/466/130/475"), (some ⟨2016, 12, 8, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/404/130"), (some "492/135/158/466/130/486"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/419"), (some "492/134/355/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/433"), (some "492/134/355/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/447"), (some "492/134/355/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/1"), (some "492/134/355/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/17"), (some "492/134/355/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/30"), (some "492/138/78/466/130"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/30"), (some "492/136/207/466/130"), (some ⟨2013, 11, 11, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/30"), (some "492/136/38/466/130"), (some ⟨2013, 5, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/43"), (some "492/134/355/466/271/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/54"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/69"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/81"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/95"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/106"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/117"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/131"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/153"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/164"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/177"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/189"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/202"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/217"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/230"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/242"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/256"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/272"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/287"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/299"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/310"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/321"), (some "492/135/58/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/332"), (some "492/134/355/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities23, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/501/332"), (some "492/134/170/466/271/464"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/343"), (some "492/134/170/466/271/468"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/354"), (some "492/134/170/466/271/468"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/365"), (some "492/134/170/466/271/468"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/372"), (some "492/134/170/466/271/468"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/375"), (some "492/134/170/466/271/470"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2011, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/378"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/380"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/382"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/384"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/386"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/388"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/389"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/390"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/391"), (some "492/134/355/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/393"), (some "492/134/355/466/271/475"), (some ⟨2012, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities28, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/189/501/393"), (some "492/134/170/466/271/473"), (some ⟨2011, 8, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities29, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/397"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/399"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/403"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/405"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/406"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/407"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/409"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/410"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/411"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/412"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/414"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/416"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/189/501/418"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/420"), (some "492/135/158/466/130/488"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "491/134/189/501/435"), (some "492/135/58/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/436"), (some "492/135/385/466/130/464"), (some ⟨2013, 1, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2013, 1, 7, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/437/0"), (some "492/135/158/466/271/464"), (some ⟨2012, 6, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities33, .wholeStartAgrees, [⟨2012, 6, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/437/271"), (some "492/135/158/466/271/464"), (some ⟨2012, 6, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities33, .wholeStartAgrees, [⟨2012, 6, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/440"), (some "492/135/385/466/130/468"), (some ⟨2013, 1, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities34, .wholeStartAgrees, [⟨2013, 1, 7, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/448/130"), (some "492/135/158/466/374"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities35, .wholeStartAgrees, [⟨2012, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/449"), (some "492/135/158/466/271/468"), (some ⟨2012, 6, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2012, 6, 11, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/455"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/457"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1),
  (⟨(some "491/134/189/501/458"), (some "492/134/170/466/130"), (some ⟨2011, 7, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 7, 5, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
