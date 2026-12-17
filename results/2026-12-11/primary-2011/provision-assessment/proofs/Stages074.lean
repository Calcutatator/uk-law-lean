import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/408/466/404/480", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/500/81", "507/134/131/500/95", "507/134/131/500/117"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/400/466/374/0/503/480", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/500/81/495/0"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities2 : List StartAuthority := []
private def authorities3 : List StartAuthority := [⟨"508/135/400/466/374/0/503/482", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/500/81/495/396/404", "507/134/131/500/81/495/397"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/400/466/374/0/465", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/500/117/495/271"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/408/466/374/470", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["507/134/131/500/131"], []⟩, (some [.england, .wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/81/495/410"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/411"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/412"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/414"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/416"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/418"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/420"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/0"), (some "508/135/400/466/374/0/503/480"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/217"), (some "508/135/400/466/374/0/503/481"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/81/495/396/404"), (some "508/135/400/466/374/0/503/482"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/81/495/397"), (some "508/135/400/466/374/0/503/482"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/0"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/95/495/130"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/271"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/374"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/392"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/404"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/419"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/433"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/447"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/1"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/17"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/30"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/43"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/95/495/54"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/69"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/81"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/95"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/95/495/106"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/0"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/130"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/374"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/392"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/404"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/419"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/433"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/117/495/447"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/1"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/17"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/30"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/43"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/54"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/69"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/81"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/95"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/106"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/117"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/131"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/117/495/153"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/164"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/177"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/189"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/202"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/217"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/230"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/242"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/256"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/272"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/287"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/299"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/117/495/310"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/321"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/332"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/343"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/354"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/365"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/372"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/375"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/378"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/380"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/382"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/384"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/117/495/386"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/388"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/389"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/390"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/391"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/393"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/394"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/395"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/396"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/397"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/398"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/399"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/117/495/400"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/401"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/403"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/405"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/406"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/407"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/409"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/410"), (some "508/135/408/466/404/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/117/495/271"), (some "508/135/400/466/374/0/465"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/0"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/130"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/271"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
