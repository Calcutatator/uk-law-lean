import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"492/138/202/466/130", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["491/134/202/501/177", "491/134/202/501/189", "491/134/202/501/202", "491/134/202/501/217", "491/134/202/501/230", "491/134/202/501/242", "491/134/202/501/256", "491/134/202/501/272", "491/134/202/501/287", "491/134/202/501/299", "491/134/202/501/310", "491/134/202/501/321", "491/134/202/501/332", "491/134/202/501/343", "491/134/202/501/354", "491/134/202/501/365", "491/134/202/501/372", "491/134/202/501/375", "491/134/202/501/378", "491/134/202/501/380", "491/134/202/501/382", "491/134/202/501/384", "491/134/202/501/386", "491/134/202/501/388", "491/134/202/501/389", "491/134/202/501/390", "491/134/202/501/391", "491/134/202/501/393", "491/134/202/501/394", "491/134/202/501/395", "491/134/202/501/396", "491/134/202/501/397", "491/134/202/501/398", "491/134/202/501/399", "491/134/202/501/400", "491/134/202/501/401", "491/134/202/501/403", "491/134/202/501/405", "491/134/202/501/406", "491/134/202/501/407", "491/134/202/501/409", "491/134/202/501/410", "491/134/202/501/411", "491/134/202/501/412", "491/134/202/501/414", "491/134/202/501/416", "491/134/202/501/418", "491/134/202/501/420", "491/134/202/501/421", "491/134/202/501/422", "491/134/202/501/424", "491/134/202/501/425", "491/134/202/501/426", "491/134/202/501/427", "491/134/202/501/428", "491/134/202/501/429", "491/134/202/501/431"], ["491/134/202/501/409/0/473"]⟩, (some [.northernIreland]), .qualified⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/0/495/0"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/130"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/271"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/374"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/392"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/404"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/419"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/433"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/500/0/495/0"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/130"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/271"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/374"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/0/495/392"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/404"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/419"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/0/495/433"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/0"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/130"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/271"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/374"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/392"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/404"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/419"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/433"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/374/495/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/392"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/419"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/374/495/433"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/0"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/130"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/271"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/374"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/392/495/392"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/404"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/419"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/392"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/392/495/419"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/0"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/130"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/271"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/374"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/392"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/404"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/419"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/433"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/447"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/1"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/17"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/30"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/43"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/54"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/69"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/81"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/95"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/106"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/117"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/131"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/153"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/164"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/177"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/189"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/202"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/217"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/230"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/242"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/256"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/272"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/287"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/299"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/310"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/321"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/332"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/343"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/354"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/365"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/372"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/375"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/378"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/380"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/382"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/384"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/386"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/388"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/389"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/390"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/391"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/393"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
