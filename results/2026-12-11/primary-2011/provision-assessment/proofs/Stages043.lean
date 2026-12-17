import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/177"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/189"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/202"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/217"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/230"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/242"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/256"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/272"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/287"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/299"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/310"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/321"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/332"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/343"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/354"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/365"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/372"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/375"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/378"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/380"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/382"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/384"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/386"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/388"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/389"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/390"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/391"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/393"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/394"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/395"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/396"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/397"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/398"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/399"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/400"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/401"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/403"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/405"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/406"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/407"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/409"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/410"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/411"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/412"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/414"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/416"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/418"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/420"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/421"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/422"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/424"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/425"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/426"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/427"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/428"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/429"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/431"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/434"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/435"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/436"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/437"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/438"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/439"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/440"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/441"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/443"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/445"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/448"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/449"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/450"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/452"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/453"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/454"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/455"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/457"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/458"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/460"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/2"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/4"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/5"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/6"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/7"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/8"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/9"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/501/11"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/12"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/14"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/18"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/19"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/501/20"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
