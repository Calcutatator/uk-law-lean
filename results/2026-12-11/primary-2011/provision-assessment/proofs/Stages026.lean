import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/130/0", "491/134/17/501/130/271"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/69"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/256"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/287/0"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/299"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/310"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/343"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/365"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/372"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/375"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/380"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/382"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/384"], []⟩, none, .whole⟩,
  ⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/386"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"492/134/80/466/130", ⟨2011, 4, 3, by decide +kernel⟩, ⟨["491/134/43/501/0", "491/134/43/501/130", "491/134/43/501/271", "491/134/43/501/374", "491/134/43/501/392", "491/134/43/501/404", "491/134/43/501/419", "491/134/43/501/433", "491/134/43/501/447", "491/134/43/501/1", "491/134/43/501/17", "491/134/43/501/30", "491/134/43/501/43", "491/134/43/501/54", "491/134/43/501/81", "491/134/43/500/0", "491/134/43/500/130", "491/134/43/500/374"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"492/135/153/466/130/0", ⟨2012, 1, 30, by decide +kernel⟩, ⟨["491/134/69/501/17"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"492/135/153/466/130/130/464", ⟨2012, 3, 12, by decide +kernel⟩, ⟨["491/134/69/501/17"], []⟩, (some [.northernIreland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/501/189"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/202"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/217"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/230"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/242"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/256"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/272"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/287/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/299"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/310"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/321"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/343"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/501/365"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/372"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/375"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/380"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/382"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/384"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/386"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/389/0"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/389/271"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/389/374"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/389/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/389/130"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/500/0/495/0"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/271"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/374"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/392"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/404"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/419"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/433"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/447/0"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/447/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/447/271"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/447/374"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/500/0/495/447/392"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/447/404"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/1"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/17"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/30"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/43"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/54"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/69"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/0/495/81"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/500/130"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/130/0"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/501/130/271"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/287/0"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/0"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/501/130"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/501/271"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/501/374"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/501/392"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/404"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/419"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/433"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/447"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/1"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/43/501/17"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/30"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/43"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/54"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/501/81"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/500/0/495/0"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 4, 3, by decide +kernel⟩], 1),
  (⟨(some "491/134/43/500/0/495/130"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/500/0/495/271"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/500/0/495/374"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/500/0/495/392"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/500/0/495/404"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/43/500/130"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/43/500/374"), (some "492/134/80/466/130"), (some ⟨2011, 4, 3, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/69/501/0"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/130"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/271"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/374"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/392"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/404"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/419"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/433"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/447"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/1"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/17"), (some "492/135/153/466/130/0"), (some ⟨2012, 1, 30, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/501/17"), (some "492/135/153/466/130/130/464"), (some ⟨2012, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/69/501/30"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/43"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/54"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/69"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/81"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/95"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/106"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/117"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/131"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/153"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/164"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
