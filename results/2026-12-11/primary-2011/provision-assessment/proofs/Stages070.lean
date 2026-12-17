import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/134/255/466/130/480", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/500/392", "507/134/131/500/404", "507/134/131/500/419"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/404/495/1"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/17"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/30"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/43"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/54"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/69"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/81"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/95"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/106"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/117"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/131"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/153"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/404/495/164"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/177"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/189"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/202"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/217"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/230"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/242"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/256"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/272"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/287"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/299"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/310"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/404/495/321"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/332"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/343"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/354"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/365"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/0"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/130"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/271"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/374"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/392"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/404"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/419"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/419/495/433"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/447"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/1"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/17"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/30"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/43"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/54"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/69"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/81"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/95"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/106"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/117"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/419/495/131"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/153"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/164"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/177"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/189"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/202"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/217"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/230"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/242"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/256"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/272"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/287"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/419/495/299"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/310"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/321"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/332"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/343"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/354"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/365"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/372"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/375"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/378"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/380"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/382"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/419/495/384"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/386"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/388"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/389"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/390"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/391"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/393"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/394"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/395"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/396"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/419/495/397"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/447/495/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/447/495/130"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/271"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/374"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/392"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/404"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/419"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/0"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/130"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/271"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/374"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/392"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/447/495/404"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
