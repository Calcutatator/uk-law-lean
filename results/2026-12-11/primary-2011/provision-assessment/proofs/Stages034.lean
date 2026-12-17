import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/138/202/466/130", ⟨2015, 2, 1, by decide +kernel⟩, ⟨["491/134/202/501/177", "491/134/202/501/189", "491/134/202/501/202", "491/134/202/501/217", "491/134/202/501/230", "491/134/202/501/242", "491/134/202/501/256", "491/134/202/501/272", "491/134/202/501/287", "491/134/202/501/299", "491/134/202/501/310", "491/134/202/501/321", "491/134/202/501/332", "491/134/202/501/343", "491/134/202/501/354", "491/134/202/501/365", "491/134/202/501/372", "491/134/202/501/375", "491/134/202/501/378", "491/134/202/501/380", "491/134/202/501/382", "491/134/202/501/384", "491/134/202/501/386", "491/134/202/501/388", "491/134/202/501/389", "491/134/202/501/390", "491/134/202/501/391", "491/134/202/501/393", "491/134/202/501/394", "491/134/202/501/395", "491/134/202/501/396", "491/134/202/501/397", "491/134/202/501/398", "491/134/202/501/399", "491/134/202/501/400", "491/134/202/501/401", "491/134/202/501/403", "491/134/202/501/405", "491/134/202/501/406", "491/134/202/501/407", "491/134/202/501/409", "491/134/202/501/410", "491/134/202/501/411", "491/134/202/501/412", "491/134/202/501/414", "491/134/202/501/416", "491/134/202/501/418", "491/134/202/501/420", "491/134/202/501/421", "491/134/202/501/422", "491/134/202/501/424", "491/134/202/501/425", "491/134/202/501/426", "491/134/202/501/427", "491/134/202/501/428", "491/134/202/501/429", "491/134/202/501/431"], ["491/134/202/501/409/0/473"]⟩, (some [.northernIreland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/433"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/447"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/447"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/1"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/1"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/17"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/17"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/30"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/30"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/43"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/43"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/54"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/54"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/69"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/69"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/81"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/81"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/95"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/95"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/106"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/106"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/117"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/117"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/131"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/131"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/153"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/153"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/164"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/164"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/177"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/177"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/189"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/189"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/202"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/202"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/217"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/217"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/230"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/230"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/242"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/242"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/256"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/256"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/272"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/272"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/287"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/287"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/299"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/299"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/310"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/310"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/321"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/321"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/332"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/332"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/343"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/343"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/354"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/354"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/365"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/365"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/372"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/372"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/375"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/375"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/378"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/378"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/380"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/380"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/382"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/382"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/384"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/384"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/386"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/386"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/388"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/388"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/389"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/389"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/390"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/390"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/391"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/391"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/393"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/501/393"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/394"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/394"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/395"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/395"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/396"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/396"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/397"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/397"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/398"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/202/501/398"), (some "492/138/202/466/271"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/399"), (some "492/138/202/466/130"), (some ⟨2015, 2, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
