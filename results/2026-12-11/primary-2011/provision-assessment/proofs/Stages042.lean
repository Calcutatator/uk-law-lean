import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/501/54"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/69"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/81"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/95"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/106"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/117"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/131"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/153"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/164"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/177"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/189"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/202"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/501/217"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/230"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/242"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/256"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/272"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/287"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/299"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/310"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/321"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/0"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/130"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/271"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/500/0/495/374"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/392"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/404"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/419"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/433"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/447"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/1"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/17"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/30"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/43"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/54"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/69"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/500/0/495/81"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/95"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/106"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/117"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/131"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/153"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/0/495/164"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/0"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/130"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/271"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/374"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/392"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/500/130/495/404"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/419"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/433"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/447"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/1"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/17"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/30"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/43"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/54"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/69"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/130/495/81"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/500/271"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/501/271"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/271"), (some "505/134/271/466/130"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/392/0"), (some "505/134/271/466/130"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/0"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/130"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/374"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/392/130"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/392/271"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/501/404"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/500/0"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/500/130/495/0"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/500/130/495/130"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/130/500/130/495/271"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/130/500/130/495/374"), (some "505/134/0/466/130"), (some ⟨2011, 7, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/43"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/54"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/69"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/81"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/95"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/106"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/117"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/131"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/153"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/164"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
