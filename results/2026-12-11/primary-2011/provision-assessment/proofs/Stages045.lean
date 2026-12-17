import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/134/213/466/271/473", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/164"], []⟩, none, .qualified⟩]
private def authorities1 : List StartAuthority := [⟨"508/134/213/466/392", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/374/496/130", "507/134/374/501/17", "507/134/374/501/30", "507/134/374/501/43", "507/134/374/501/54", "507/134/374/501/69", "507/134/374/501/81", "507/134/374/501/95", "507/134/374/501/106", "507/134/374/501/117", "507/134/374/501/131", "507/134/374/501/153", "507/134/374/501/164", "507/134/374/501/177", "507/134/374/501/189", "507/134/374/501/202", "507/134/374/501/217", "507/134/374/501/230"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"508/134/213/466/271/479", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/177"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/213/466/130/477", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/501/202"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/134/213/466/271/480", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/217/0"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := []
private def authorities6 : List StartAuthority := [⟨"508/134/213/466/130/473", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/500/130/495/0", "507/134/374/500/130/495/130/0"], []⟩, none, .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"508/134/213/466/130/475", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/500/130/496/130", "507/134/374/500/130/495/271", "507/134/374/500/130/495/374", "507/134/374/500/130/495/392", "507/134/374/500/130/495/404", "507/134/374/500/130/495/419", "507/134/374/500/130/495/433", "507/134/374/500/130/495/447", "507/134/374/500/130/495/1"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/134/213/466/271/470", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/131/271", "507/134/374/500/130"], []⟩, none, .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"508/134/213/466/271/477", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/500/271/495/130/0", "507/134/374/500/271/495/130/271", "507/134/374/500/271/495/130/374", "507/134/374/500/271/495/271"], []⟩, none, .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"508/134/213/466/271/478", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/500/271/495/433/0", "507/134/374/500/271/495/433/130", "507/134/374/500/271/495/433/271"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/501/164"), (some "508/134/213/466/271/473"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/164"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/177"), (some "508/134/213/466/271/479"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/177"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/189"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/202"), (some "508/134/213/466/130/477"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/217/0"), (some "508/134/213/466/271/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/217/0"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/217/130"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/0/495/0"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/130"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/271"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/0/495/374"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/392"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/404"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/419"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/433"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/447"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/1"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/17"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/30"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/43"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/54"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/69"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/0/495/81"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/95"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/106"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/117"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/131"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/153"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/164"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/177"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/189"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/202"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/217"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/230"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/0/495/242"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/0/495/256"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/130/495/0"), (some "508/134/213/466/130/473"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/130/0"), (some "508/134/213/466/130/473"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/271"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/374"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/392"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/404"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/419"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/433"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/447"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/1"), (some "508/134/213/466/130/475"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/130/495/0"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/130/0"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/130/130"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/17"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/30"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/43"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/54"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/69"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/81"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/95"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/106"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/117"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/130/495/131"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/153"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/164"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/177"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/189"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/202"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/217"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/230"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/130/495/242"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/0"), (some "508/134/213/466/271/475/480"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/271/495/404/0"), (some "508/134/213/466/271/475/481"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/271/495/404/130"), (some "508/134/213/466/271/475/481"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/271/495/1"), (some "508/134/213/466/271/475/482"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/271/495/17"), (some "508/134/213/466/271/475/482"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/271/495/30"), (some "508/134/213/466/271/475/482"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/500/271/495/130/0"), (some "508/134/213/466/271/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/130/271"), (some "508/134/213/466/271/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/130/374"), (some "508/134/213/466/271/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/271"), (some "508/134/213/466/271/477"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/0"), (some "508/134/213/466/271/478"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/130"), (some "508/134/213/466/271/478"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/271"), (some "508/134/213/466/271/478"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/130/0"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/130/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/500/271/495/130/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/130/130"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/392"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/404/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/404/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/419"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/0"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/130"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/271"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/500/271/495/433/374"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
