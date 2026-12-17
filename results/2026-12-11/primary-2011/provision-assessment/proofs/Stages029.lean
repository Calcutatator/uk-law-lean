import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/135/378/466/130", ⟨2012, 2, 13, by decide +kernel⟩, ⟨["491/134/117/501/374", "491/134/117/501/392", "491/134/117/501/30", "491/134/117/501/81", "491/134/117/500/130"], []⟩, (some [.northernIreland]), .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/106/500/271/495/374"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/392"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/404"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/419"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/433"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/374"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/0"), none, (some ⟨2012, 12, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/0"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/130"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/271"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/374"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/374"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/117/501/392"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/392"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/501/404"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/419"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/1"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/17"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/30"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/30"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/501/43"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/69"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/81"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/501/81"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/117/500/0/495/0"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/130"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/271"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/374"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/392"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/404"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/0/495/419"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/0"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/130"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/271"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/374"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/392"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/117/500/130/495/404"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/419"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/433"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/447"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/1"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/17"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/30"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/43"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/54"), (some "492/135/448/466/130"), (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/117/500/130/495/0"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/130"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/271"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/117/500/130/495/374"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/392"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/404"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/419"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/433"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/447"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/1"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/17"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/30"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/43"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/117/500/130/495/54"), (some "492/135/378/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/131/501/0/271/468"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/131/501/0/374"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/130"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/271"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/374"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/419"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/433"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/447/374/468"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/447/392"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/1"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/17"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/43"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/54"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/131/501/69"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/81"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/95"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/117"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/131"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/153"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/164"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/177"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/189"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/202"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/217"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/230"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/131/501/242"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/256"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/272"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/287"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/501/310"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/500/0"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/500/0/495/130"), (some "492/135/376/500"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/500/0/495/271"), (some "492/135/376/500"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/500/0/495/374"), (some "492/135/376/500"), (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/131/500/130"), none, (some ⟨2012, 11, 16, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "492/134/303/466/130"), (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .targetUnresolved, [], 2),
  (⟨(some "491/134/131/501/392"), (some "492/134/303/466/130"), (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
