import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/254/466/130/480", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/81"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/319"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/320"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/323"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/324"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/325"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/334"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/335"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/336"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/342"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/353"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/360"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/361"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/367"), (some "508/135/254/466/130/480"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/81/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/43"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/54"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/81"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/106/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/106/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/164"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/177"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/189"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/202"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/217"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/230"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/242"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/256"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/272"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/287/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/287/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/287/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/299"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/310"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/321"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/332/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/332/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/343/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/343/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/354"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/365"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/372"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/375"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/378"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/380"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/382"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/384"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/386"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/388"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/389"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/390"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/391"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/393"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/394"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/395"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/396"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/397"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/398"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/400"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/401"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/403"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/405"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/406"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/407"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/409"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/410"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/411"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/412"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/414"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/416"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/418"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/420"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/421"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/422"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/424"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/431"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/434"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/435"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/436"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/437"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/438"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/439/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/439/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/440"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/441"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/443"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/445"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/448"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/449"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/450"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/452"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/454"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/455"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/457"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/458"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
