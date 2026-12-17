import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/408/466/374/470", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["507/134/131/500/131"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/3/466/271/475", ⟨2012, 5, 3, by decide +kernel⟩, ⟨["507/134/131/500/177"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/408/466/271/468", ⟨2012, 3, 30, by decide +kernel⟩, ⟨["507/134/131/500/189"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"508/134/237/466/130", ⟨2011, 11, 17, by decide +kernel⟩, ⟨["507/134/153/501/384"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/167/466/392", ⟨2013, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/0"], []⟩, none, .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/0/271", "507/134/153/501/0/374", "507/134/153/501/374", "507/134/153/501/365", "507/134/153/501/372", "507/134/153/501/418", "507/134/153/501/420", "507/134/153/500/0", "507/134/153/500/106"], []⟩, none, .whole⟩,
  ⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/242", "507/134/153/501/256"], []⟩, none, .remainder⟩,
  ⟨"508/135/13/466/271", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["507/134/153/501/0/0", "507/134/153/501/0/130", "507/134/153/501/393"], []⟩, none, .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/130", "507/134/153/501/271", "507/134/153/501/419", "507/134/153/501/433", "507/134/153/501/447", "507/134/153/501/1", "507/134/153/501/17", "507/134/153/501/30", "507/134/153/501/54", "507/134/153/501/69", "507/134/153/501/81", "507/134/153/501/95", "507/134/153/501/153", "507/134/153/501/202", "507/134/153/501/230", "507/134/153/501/391", "507/134/153/501/397", "507/134/153/501/400", "507/134/153/501/412", "507/134/153/501/414", "507/134/153/501/416", "507/134/153/501/421", "507/134/153/501/422", "507/134/153/501/424/271", "507/134/153/500/130", "507/134/153/500/271", "507/134/153/500/392", "507/134/153/500/404", "507/134/153/500/419", "507/134/153/500/447", "507/134/153/500/30", "507/134/153/500/43", "507/134/153/500/81", "507/134/153/500/95"], ["507/134/153/500/43/495/95/130"]⟩, none, .whole⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/217", "507/134/153/501/396", "507/134/153/500/433"], []⟩, none, .remainder⟩,
  ⟨"508/135/451/466/130", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/153/501/424/0"], []⟩, none, .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/392", "507/134/153/501/394", "507/134/153/500/433/495/69"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/130", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/153/501/217/0", "507/134/153/500/433/495/17", "507/134/153/500/433/495/164", "507/134/153/500/433/495/217"], []⟩, none, .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/167/466/271", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["507/134/153/501/43", "507/134/153/500/374"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/106", "507/134/153/501/117", "507/134/153/501/131", "507/134/153/501/164", "507/134/153/501/242/392", "507/134/153/501/299", "507/134/153/501/321", "507/134/153/501/332", "507/134/153/501/343", "507/134/153/501/375/374", "507/134/153/501/380/433", "507/134/153/501/382", "507/134/153/501/388", "507/134/153/501/395", "507/134/153/501/398", "507/134/153/501/399", "507/134/153/501/403", "507/134/153/501/405", "507/134/153/501/407", "507/134/153/501/409", "507/134/153/501/410", "507/134/153/501/411", "507/134/153/501/425", "507/134/153/500/1", "507/134/153/500/54", "507/134/153/500/69", "507/134/153/500/17/495/271", "507/134/153/500/17/495/374", "507/134/153/500/17/495/392", "507/134/153/500/17/495/404", "507/134/153/500/17/495/419", "507/134/153/500/17/495/433", "507/134/153/500/17/495/447", "507/134/153/500/17/495/1", "507/134/153/500/17/495/17"], []⟩, none, .whole⟩,
  ⟨"508/135/438/466/271", ⟨2012, 2, 1, by decide +kernel⟩, ⟨["507/134/153/501/256/0", "507/134/153/501/256/130", "507/134/153/501/256/433", "507/134/153/501/354", "507/134/153/501/396", "507/134/153/500/17/495/0", "507/134/153/500/17/495/130"], []⟩, none, .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/451/466/271", ⟨2012, 5, 1, by decide +kernel⟩, ⟨["507/134/153/501/177", "507/134/153/501/189"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/131/495/374"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/392"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/404"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/419"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/433"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/131/495/447"), (some "508/135/408/466/374/470"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/0"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/130"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/271"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/374"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/392"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/404"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/177/495/419"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/433"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/447"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/1"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/17"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/30"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/43"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/54"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/69"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/177/495/81"), (some "508/135/3/466/271/475"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/0"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/130"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/189/495/271"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/374"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/392"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/404"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/419"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/433"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/189/495/447"), (some "508/135/408/466/271/468"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/202/496/392"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/177"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/287"), (some "508/135/65/466/130/480"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .remainder⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/392"), (some "508/135/65/466/392/473"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/0"), (some "508/135/3/466/130/473"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/202/496/310"), (some "508/135/3/466/271/477"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/374"), (some "508/135/3/466/374/470"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .remainder⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/130"), (some "514/135/444/466/130/479/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/419"), (some "514/135/444/466/271/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/1"), (some "514/135/444/466/271/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/374"), (some "508/135/408/466/130/470"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/299"), (some "508/135/408/466/374/473"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/419"), (some "508/135/408/466/392/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/1"), (some "508/135/408/466/392/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/217"), (some "508/135/408/466/404/485/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/230"), (some "508/135/408/466/404/485/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/287"), (some "508/135/408/466/404/485/481"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/202/496/131"), (some "508/135/408/466/419/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/153"), (some "508/135/408/466/419/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/106"), (some "508/135/408/466/433/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/117"), (some "508/135/408/466/433/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/272"), (some "508/135/408/466/433/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/321"), (some "508/135/408/466/433/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/130"), (some "508/135/379/466/130/477"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/271"), (some "508/135/379/466/130/478"), (some ⟨2012, 2, 18, by decide +kernel⟩), none, .whole⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/447"), (some "508/135/400/466/271/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/374"), (some "508/135/400/466/374/0/476/480"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/447"), (some "508/135/400/466/374/0/476/481"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/17"), (some "508/135/400/466/374/0/476/482"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/202/496/30"), (some "508/135/400/466/374/0/476/482"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/43"), (some "508/135/400/466/374/0/476/482"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/202"), (some "508/135/400/466/374/0/476/483"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/202/496/392"), (some "508/135/400/466/392/0/470"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/153/501/384"), (some "508/134/237/466/130"), (some ⟨2011, 11, 17, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/0"), (some "508/135/167/466/392"), (some ⟨2013, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/130"), (some "508/135/167/466/392"), (some ⟨2013, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/0"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/130"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/271"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .whole⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/0/374"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .whole⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/130"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/271"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/374"), (some "508/135/13/466/271"), (some ⟨2012, 9, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/392"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .whole⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/419"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/433"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/447"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/1"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/17"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/30"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/43"), (some "508/135/167/466/271"), (some ⟨2012, 10, 1, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/54"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/69"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/153/501/81"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/95"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/106"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/117"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/131"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/153"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/164"), (some "508/135/438/466/271"), (some ⟨2012, 2, 1, by decide +kernel⟩), none, .whole⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/177"), (some "508/135/451/466/271"), (some ⟨2012, 5, 1, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/189"), (some "508/135/451/466/271"), (some ⟨2012, 5, 1, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/202"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/217/0"), (some "508/135/451/466/130"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/153/501/217/0"), (some "508/135/438/466/130"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
