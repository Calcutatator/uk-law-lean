import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/134/159/466/130", ⟨2011, 6, 13, by decide +kernel⟩, ⟨["491/134/69/501/332"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"492/135/153/466/130/130/468", ⟨2012, 3, 12, by decide +kernel⟩, ⟨["491/134/69/500/271/496/0"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"492/135/370/466/130/464", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["491/134/81/501/404"], ["491/134/81/501/404/81", "491/134/81/501/404/95"]⟩, (some [.northernIreland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/501/177"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/189"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/202"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/217"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/230"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/242"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/256"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/272"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/287"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/299"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/310"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/321"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/501/332"), (some "492/134/159/466/130"), (some ⟨2011, 6, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 6, 13, by decide +kernel⟩], 1),
  (⟨(some "491/134/69/501/343"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/354"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/365"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/501/372"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/0"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/130"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/271"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/374"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/392"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/404"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/419"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/500/0/495/433"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/0/495/447"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/0"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/130"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/271"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/374"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/392"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/404"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/419"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/433"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/447"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/1"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/500/130/495/17"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/30"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/43"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/54"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/69"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/81"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/95"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/106"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/130/495/117"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/271/496/0"), (some "492/135/153/466/130/130/468"), (some ⟨2012, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "491/134/69/500/271/496/0"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/69/500/271/496/130"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/69/500/271/496/271"), none, (some ⟨2011, 8, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/0"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/130"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/271"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/374"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/392"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "492/135/370/466/130/464"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "491/134/81/501/404/81"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/404/95"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/419"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/433"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/501/447"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/1"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/17"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/30"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/43"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/54"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/69"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/81"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/95"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/106"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/117"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/131"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/501/153"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/164"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/177"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/189"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/202"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/217"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/230"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/242"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/256"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/272"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/287"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/299"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/501/310"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/321"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/332"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/343"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/354"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/365"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/372"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/375"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/378"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/380"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/382"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/384"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
