import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/394"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/395"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/396"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/397"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/398"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/399"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/400"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/401"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/403"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/405"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/406"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/407"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/409"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/410"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/411"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/412"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/414"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/416"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/418"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/420"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/421"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/422"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/424"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/425"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/426"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/427"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/428"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/429"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/431"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/434"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/435"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/436"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/437"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/438"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/439"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/440"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/441"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/443"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/445"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/448"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/449"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/450"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/452"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/453"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/454"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/455"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/457"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/458"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/460"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/2"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/4"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/5"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/6"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/7"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/8"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/9"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/11"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/12"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/14"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/18"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/19"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/0"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/130"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/271"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/374"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/392"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/404"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/419"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/433"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/447"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/1"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/17"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/30"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/43"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/54"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/69"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/81"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/95"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/106"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/117"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/131"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/153"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/164"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/177"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/189"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/202"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/217"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/230"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/242"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/256"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/272"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/287"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/299"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/310"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/321"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/332"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
