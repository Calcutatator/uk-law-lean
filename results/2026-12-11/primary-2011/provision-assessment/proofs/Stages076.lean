import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/130", "507/134/153/501/271", "507/134/153/501/419", "507/134/153/501/433", "507/134/153/501/447", "507/134/153/501/1", "507/134/153/501/17", "507/134/153/501/30", "507/134/153/501/54", "507/134/153/501/69", "507/134/153/501/81", "507/134/153/501/95", "507/134/153/501/153", "507/134/153/501/202", "507/134/153/501/230", "507/134/153/501/391", "507/134/153/501/397", "507/134/153/501/400", "507/134/153/501/412", "507/134/153/501/414", "507/134/153/501/416", "507/134/153/501/421", "507/134/153/501/422", "507/134/153/501/424/271", "507/134/153/500/130", "507/134/153/500/271", "507/134/153/500/392", "507/134/153/500/404", "507/134/153/500/419", "507/134/153/500/447", "507/134/153/500/30", "507/134/153/500/43", "507/134/153/500/81", "507/134/153/500/95"], ["507/134/153/500/43/495/95/130"]⟩, none, .whole⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/217", "507/134/153/501/396", "507/134/153/500/433"], []⟩, none, .remainder⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/424/0"], []⟩, none, .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/0/271", "507/134/153/501/0/374", "507/134/153/501/374", "507/134/153/501/365", "507/134/153/501/372", "507/134/153/501/418", "507/134/153/501/420", "507/134/153/500/0", "507/134/153/500/106"], []⟩, none, .whole⟩,
  ⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/242", "507/134/153/501/256"], []⟩, none, .remainder⟩,
  ⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/0/0", "507/134/153/501/0/130", "507/134/153/501/393"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/106", "507/134/153/501/117", "507/134/153/501/131", "507/134/153/501/164", "507/134/153/501/242/392", "507/134/153/501/299", "507/134/153/501/321", "507/134/153/501/332", "507/134/153/501/343", "507/134/153/501/375/374", "507/134/153/501/380/433", "507/134/153/501/382", "507/134/153/501/388", "507/134/153/501/395", "507/134/153/501/398", "507/134/153/501/399", "507/134/153/501/403", "507/134/153/501/405", "507/134/153/501/407", "507/134/153/501/409", "507/134/153/501/410", "507/134/153/501/411", "507/134/153/501/425", "507/134/153/500/1", "507/134/153/500/54", "507/134/153/500/69", "507/134/153/500/17/495/271", "507/134/153/500/17/495/374", "507/134/153/500/17/495/392", "507/134/153/500/17/495/404", "507/134/153/500/17/495/419", "507/134/153/500/17/495/433", "507/134/153/500/17/495/447", "507/134/153/500/17/495/1", "507/134/153/500/17/495/17"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/256/0", "507/134/153/501/256/130", "507/134/153/501/256/433", "507/134/153/501/354", "507/134/153/501/396", "507/134/153/500/17/495/0", "507/134/153/500/17/495/130"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"508/135/167/466/130", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/354", "507/134/153/500/17/495/0", "507/134/153/500/17/495/130"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/13/466/130", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["507/134/153/501/386", "507/134/153/501/424/130/464", "507/134/153/501/424/130/468"], []⟩, none, .whole⟩,
  ⟨"508/135/13/466/130", ⟨2012, 8, 1, by decide +kernel⟩, ⟨["507/134/153/501/424/130/470", "507/134/153/501/424/0"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/392", "507/134/153/501/394", "507/134/153/500/433/495/69"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/217/0", "507/134/153/500/433/495/17", "507/134/153/500/433/495/164", "507/134/153/500/433/495/217"], []⟩, none, .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/167/466/374", ⟨2013, 8, 1, by decide +kernel⟩, ⟨["507/134/153/501/424"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/217/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/217/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/230"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .targetUnresolved, [], 2),
  (⟨(some "507/134/153/501/242/392"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/0"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/130"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/433"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/0"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/130"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/256/433"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/299"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/321"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/332"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/343"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/354"), (some "508/135/167/466/130"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/354"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/365"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/372"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/375/374"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/380/433"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/382"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/386"), (some "508/135/13/466/130"), (some ⟨2012, 8, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/388"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/391"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/393"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/394"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/395"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/396"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/396"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/397"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/398"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/399"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/400"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/403"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/405"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/407"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/409"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/410"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/411"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/412"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/414"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/416"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/418"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/420"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/421"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/422"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/167/466/374"), (some ⟨2013, 8, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .targetUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/424/0"), (some "508/135/13/466/130"), (some ⟨2012, 8, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/130/464"), (some "508/135/13/466/130"), (some ⟨2012, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/130/468"), (some "508/135/13/466/130"), (some ⟨2012, 8, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/130/470"), (some "508/135/13/466/130"), (some ⟨2012, 8, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/271"), (some "508/135/167/466/374"), (some ⟨2013, 8, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/424/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/425"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/0"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/130"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/271"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/374"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/0/495/392"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/404"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/419"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/433"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/447"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/1"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/17"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/30"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/0/495/43"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/130/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/404"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/419"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/433"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/447"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/1"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/17"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/30"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/43"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/54"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/69"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/130/495/81"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/95"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/106"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/117"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/131"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/153"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/164"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/177"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/189"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/202"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/217"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/130/495/230"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
