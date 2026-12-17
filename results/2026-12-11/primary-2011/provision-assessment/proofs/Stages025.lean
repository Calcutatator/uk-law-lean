import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/134/283/466/130/271", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/1/501/130", "491/134/1/501/271", "491/134/1/501/43", "491/134/1/501/95", "491/134/1/501/106", "491/134/1/501/117", "491/134/1/501/131", "491/134/1/501/164", "491/134/1/501/202", "491/134/1/501/230", "491/134/1/501/287"], []⟩, (some [.northernIreland]), .remainder⟩,
  ⟨"492/134/283/466/130/271", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["491/134/1/501/0", "491/134/1/501/374", "491/134/1/501/392", "491/134/1/501/404", "491/134/1/501/419", "491/134/1/501/433", "491/134/1/501/447", "491/134/1/501/1", "491/134/1/501/17", "491/134/1/501/30", "491/134/1/501/54", "491/134/1/501/69", "491/134/1/501/81", "491/134/1/501/153", "491/134/1/501/177", "491/134/1/501/189", "491/134/1/501/217", "491/134/1/501/242", "491/134/1/501/256", "491/134/1/501/272", "491/134/1/501/299", "491/134/1/501/310", "491/134/1/501/321", "491/134/1/501/354", "491/134/1/501/365", "491/134/1/501/372", "491/134/1/501/375", "491/134/1/501/378", "491/134/1/501/386", "491/134/1/501/388", "491/134/1/500/0", "491/134/1/500/130"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"492/134/283/466/130/130", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["491/134/1/501/43"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"492/138/239/466/130", ⟨2015, 6, 23, by decide +kernel⟩, ⟨["491/134/17/501/0", "491/134/17/501/374", "491/134/17/501/392", "491/134/17/501/433", "491/134/17/501/43", "491/134/17/501/54"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"492/136/7/466/130", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["491/134/17/501/130/0", "491/134/17/501/130/271"], []⟩, none, .whole⟩,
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

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/447/500/0/495/271"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/374"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/392"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/404"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/419"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/130"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/0"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/130"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/130"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/271"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/271"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/374"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/1/501/392"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/404"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/419"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/433"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/447"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/1"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/17"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/30"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/43"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/43"), (some "492/134/283/466/130/130"), (some ⟨2011, 11, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/1/501/43"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/54"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/1/501/69"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/81"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/95"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/95"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/106"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/106"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/117"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/117"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/131"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/131"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/153"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/164"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/1/501/164"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/177"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/189"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/202"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/202"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/217"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/230"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/1/501/230"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/242"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/256"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/272"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/287"), none, (some ⟨2011, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/1/501/287"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/1/501/299"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/310"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/321"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/354"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/365"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/372"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/375"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/378"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/386"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/501/388"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/0"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/1/500/0/495/130"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/271"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/374"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/392"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/404"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/0/495/419"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/1/500/130"), (some "492/134/283/466/130/271"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/0"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/0"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/130/130"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/271"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/374"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/501/374"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/392"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/392"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/404"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/419"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/433"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/433"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/447"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/1"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/17"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/30"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/43"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/17/501/43"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/54"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/54"), (some "492/138/239/466/130"), (some ⟨2015, 6, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/17/501/69"), (some "492/136/7/466/130"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "491/134/17/501/81"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/95"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/106"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/117"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/131"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/153"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/164"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/17/501/177"), none, (some ⟨2015, 10, 5, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
