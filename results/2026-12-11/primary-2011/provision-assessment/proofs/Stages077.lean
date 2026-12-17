import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/130", "507/134/153/501/271", "507/134/153/501/419", "507/134/153/501/433", "507/134/153/501/447", "507/134/153/501/1", "507/134/153/501/17", "507/134/153/501/30", "507/134/153/501/54", "507/134/153/501/69", "507/134/153/501/81", "507/134/153/501/95", "507/134/153/501/153", "507/134/153/501/202", "507/134/153/501/230", "507/134/153/501/391", "507/134/153/501/397", "507/134/153/501/400", "507/134/153/501/412", "507/134/153/501/414", "507/134/153/501/416", "507/134/153/501/421", "507/134/153/501/422", "507/134/153/501/424/271", "507/134/153/500/130", "507/134/153/500/271", "507/134/153/500/392", "507/134/153/500/404", "507/134/153/500/419", "507/134/153/500/447", "507/134/153/500/30", "507/134/153/500/43", "507/134/153/500/81", "507/134/153/500/95"], ["507/134/153/500/43/495/95/130"]⟩, none, .whole⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/217", "507/134/153/501/396", "507/134/153/500/433"], []⟩, none, .remainder⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/424/0"], []⟩, none, .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/167/466/271", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["507/134/153/501/43", "507/134/153/500/374"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/392", "507/134/153/501/394", "507/134/153/500/433/495/69"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/217/0", "507/134/153/500/433/495/17", "507/134/153/500/433/495/164", "507/134/153/500/433/495/217"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/106", "507/134/153/501/117", "507/134/153/501/131", "507/134/153/501/164", "507/134/153/501/242/392", "507/134/153/501/299", "507/134/153/501/321", "507/134/153/501/332", "507/134/153/501/343", "507/134/153/501/375/374", "507/134/153/501/380/433", "507/134/153/501/382", "507/134/153/501/388", "507/134/153/501/395", "507/134/153/501/398", "507/134/153/501/399", "507/134/153/501/403", "507/134/153/501/405", "507/134/153/501/407", "507/134/153/501/409", "507/134/153/501/410", "507/134/153/501/411", "507/134/153/501/425", "507/134/153/500/1", "507/134/153/500/54", "507/134/153/500/69", "507/134/153/500/17/495/271", "507/134/153/500/17/495/374", "507/134/153/500/17/495/392", "507/134/153/500/17/495/404", "507/134/153/500/17/495/419", "507/134/153/500/17/495/433", "507/134/153/500/17/495/447", "507/134/153/500/17/495/1", "507/134/153/500/17/495/17"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/256/0", "507/134/153/501/256/130", "507/134/153/501/256/433", "507/134/153/501/354", "507/134/153/501/396", "507/134/153/500/17/495/0", "507/134/153/500/17/495/130"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/167/466/130", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/354", "507/134/153/500/17/495/0", "507/134/153/500/17/495/130"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/271/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/271/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/271/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/271/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/271/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/374"), (some "508/135/167/466/271"), (some ⟨2012, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/404"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/392/495/419"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/433"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/447"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/1"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/17"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/30"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/43"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/54"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/69"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/81"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/95"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/106"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/392/495/117"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/131"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/153"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/164"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/177"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/189"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/202"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/217"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/230"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/242"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/256"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/272"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/392/495/287"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/299"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/392/495/310"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/404/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/404/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/404/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/404/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/404/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/419/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/404"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/419"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/433"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/447"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/1"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/17"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/419/495/30"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/433/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/404"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/419"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/433"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/447"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/1"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/17"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/30"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/43"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/54"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/81"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/95"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/433/495/106"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/117"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/131"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/153"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/164"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/177"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/189"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/202"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/217"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/17"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/69"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/433/495/164"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/500/433/495/217"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/447/495/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/447/495/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/447/495/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/447/495/374"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/447/495/392"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/1/495/0"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/1/495/130"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/1/495/271"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/1/495/374"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/17/495/0"), (some "508/135/167/466/130"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/500/17/495/130"), (some "508/135/167/466/130"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
