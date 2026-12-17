import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/3/466/374/468", ⟨2012, 5, 4, by decide +kernel⟩, ⟨["507/134/131/500/130", "507/134/131/500/271"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/408/466/130/468/480", ⟨2012, 3, 9, by decide +kernel⟩, ⟨["507/134/131/500/271/495/399", "507/134/131/500/271/495/400"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities2 : List StartAuthority := []
private def authorities3 : List StartAuthority := [⟨"508/135/408/466/130/468/482", ⟨2012, 3, 9, by decide +kernel⟩, ⟨["507/134/131/500/271/495/416/130/470", "507/134/131/500/271/495/416/271"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/134/255/466/130/479", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/500/271/495/420"], []⟩, none, .whole⟩,
  ⟨"508/134/255/466/130/479", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/164"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/43"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/54"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/69"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/81"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/95"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/106"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/117"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/131"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/153"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/164"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/177"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/189"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/202"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/217"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/230"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/242"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/256"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/310"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/321"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/372"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/397"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/398"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/401"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/403"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/405"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/406"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/407"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/409"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/410"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/411"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/416/130/468"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/418"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/421"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/422"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/424"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/425"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/426"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/427"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/428"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/429"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/431"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/434"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/435"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/399"), (some "508/135/408/466/130/468/480"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/400"), (some "508/135/408/466/130/468/480"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/416/130/468"), (some "508/135/408/466/130/468/481"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/135/408/466/130/468/482"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .whole⟩, authorities3, .targetUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/1"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/17"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/272"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/287"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/299"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/332"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/343"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/354"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/365"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/375"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/378"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/380"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/382"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/384"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/386"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/388"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/389"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/390"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/391"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/393"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/394"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/395"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/396"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/412"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/414"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/271/495/420"), (some "508/134/255/466/130/479"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/374/495/374"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/419"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/433"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/447"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .targetUnresolved, [], 4),
  (⟨(some "507/134/131/500/374/495/17"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/30"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/54"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/69"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/81"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/374/495/106"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/117"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/131"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/287"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/299"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/332"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/343"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/354"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/365"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/372"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/375"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/374/495/378"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities2, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
