import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/447"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/1"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/17"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/30"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/43"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/54"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/69"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/81"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/95"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/106"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/117"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/131"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/153"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/164"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/177"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/189"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/202"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/217"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/230"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/242"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/256"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/272"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/287"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/299"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/310"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/321"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/332"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/343"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/354"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/380"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/382"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/384"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/386"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/388"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/389"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/390"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/391"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/393"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/394"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/395"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/396"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/397"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/398"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/399"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/400"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/401"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/403"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/405"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/406"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/407"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/409"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/410"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/411"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/412"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/414"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/416"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/418"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/420"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/421"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/422"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/424"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/425"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/426"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/427"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/428"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/429"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/431"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/434"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/435"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/436"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/437"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/438"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/439"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/440"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/441"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/443"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/445"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/448"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/449"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/450"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/452"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/453"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/454"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/455"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/392/500/30/495/457"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/458"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/460"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/2"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/4"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/5"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/6"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/7"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/8"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/9"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/11"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/392/500/30/495/12"), (some "508/134/181/466/271"), (some ⟨2011, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
