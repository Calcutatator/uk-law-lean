import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/135/65/466/392/464", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["507/134/131/501/217", "507/134/131/500/374"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/408/466/404/479", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/500/374/495/0", "507/134/131/500/374/495/130", "507/134/131/500/374/495/271", "507/134/131/500/374/495/95", "507/134/131/500/374/495/396", "507/134/131/500/374/495/397"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/255/466/130/480", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/500/392", "507/134/131/500/404", "507/134/131/500/419"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/380"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/384"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/386"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/388"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/389"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/391"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/393"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/394"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/395"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/398"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/399"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/403"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/405"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/406"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/43/0"), (some "508/135/65/466/130/479"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/43/130"), (some "508/135/65/466/130/479"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/287"), (some "508/135/65/466/130/479"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/374"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/419"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/433"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/447"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .targetUnresolved, [], 4),
  (⟨(some "507/134/131/500/374/495/17"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/30"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/54"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/69"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/81"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/106"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/117"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/131"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/287"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/299"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/332"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/343"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/354"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/365"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/372"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/375"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/378"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/380"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/384"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/386"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/388"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/389"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/391"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/393"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/394"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/395"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/398"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/399"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/403"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/405"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/406"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/0"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/130"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/271"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/95"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/396"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/397"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/392"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/404"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/1/271/464"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/30/271"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/43/374"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/95"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/106"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/117"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/131"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/153"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/164"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/177"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/189"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/202"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/217"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/230"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/242"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/256"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/272"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/310"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/321"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/332"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/382/404"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/386"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/389"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/390/271/464"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/396"), none, (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/392"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/0"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/130"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/271"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/374"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/392"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/404"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/419"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/433"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/404/495/447"), (some "508/134/255/466/130/480"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
