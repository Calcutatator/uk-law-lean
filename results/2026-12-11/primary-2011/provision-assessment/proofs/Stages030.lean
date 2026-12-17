import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/131/501/404"), (some "492/134/303/466/130"), (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/30"), (some "492/134/303/466/130"), (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/106"), (some "492/134/303/466/130"), (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/392"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/404"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/0"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/130"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/271"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/374"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/392"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/404"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/433"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/153/501/447"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/1"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/17"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/30"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/43"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/54"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/69"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/81"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/95"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/106"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/117"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/0"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/153/501/130"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/271"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/130"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/271"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/392"), (some "492/135/131/466/130"), (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/0"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/0"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/374"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/374/374"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/419"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/153/501/419/419"), none, (some ⟨2012, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/271"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/164/501/374"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/392"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/404"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/433"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/1"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/17"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/30"), none, (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/43"), none, (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/54"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/69"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/81"), none, (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/95"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/164/501/106"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/117"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/131"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/153"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/164"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/177"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/501/189"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/164/500"), none, (some ⟨2011, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/374"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/419"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/433"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/30/374"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/177/501/43/374"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/81/0"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/81/271"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/164"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/230"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/272"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/310"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/375"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/380"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/384"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/396"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/406"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/177/501/409"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/411"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/414"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/0"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/130"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/271"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/374"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/392"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/404"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/500/130/495/419"), none, (some ⟨2012, 1, 18, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/0"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/130"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/177/501/271"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/374"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/392"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/404"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/419"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/433"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/447"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/1"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/17"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/30"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/43"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/177/501/54"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
