import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/135/456/466/130/477", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/433", "489/134/0/501/447", "489/134/0/501/1", "489/134/0/501/30", "489/134/0/501/43", "489/134/0/501/54", "489/134/0/501/69"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/456/466/130/478", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/81"], ["489/134/0/501/81/130/464", "489/134/0/501/81/130/468"]⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"514/138/57/466/271/464", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/496/130", "489/134/0/501/130", "489/134/0/501/271", "489/134/0/501/374", "489/134/0/501/392", "489/134/0/501/404", "489/134/0/501/419", "489/134/0/501/433", "489/134/0/501/447", "489/134/0/501/1", "489/134/0/501/17", "489/134/0/501/30", "489/134/0/501/43", "489/134/0/501/54", "489/134/0/501/69", "489/134/0/501/81", "489/134/0/501/95", "489/134/0/501/106", "489/134/0/501/117", "489/134/0/501/131", "489/134/0/501/153", "489/134/0/501/164"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"514/135/456/466/130/479", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/95", "489/134/0/501/106", "489/134/0/501/117"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"514/135/16/466/130/464", ⟨2012, 4, 17, by decide +kernel⟩, ⟨["489/134/0/501/164"], ["489/134/0/501/164/130/468", "489/134/0/501/164/130/470", "489/134/0/501/164/130/473", "489/134/0/501/164/447"]⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"514/135/456/466/130/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/501/130", "489/134/0/501/177", "489/134/0/501/52", "489/134/0/501/53", "489/134/0/501/64"], []⟩, none, .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"514/135/388/466/130/468", ⟨2012, 1, 10, by decide +kernel⟩, ⟨["489/134/0/500/374/495/0", "489/134/0/500/374/495/392", "489/134/0/500/374/495/1", "489/134/0/500/374/495/17"], []⟩, none, .whole⟩,
  ⟨"514/135/388/466/130/468", ⟨2012, 1, 10, by decide +kernel⟩, ⟨["489/134/0/501/177/0"], []⟩, none, .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"514/135/388/466/130/464", ⟨2012, 1, 10, by decide +kernel⟩, ⟨["489/134/0/501/177/374"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/135/16/466/130/468", ⟨2012, 4, 17, by decide +kernel⟩, ⟨["489/134/0/501/189"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/138/57/466/271/468", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/496/374", "489/134/0/501/202", "489/134/0/501/217", "489/134/0/501/230", "489/134/0/501/242", "489/134/0/501/256", "489/134/0/501/272", "489/134/0/501/287", "489/134/0/501/299", "489/134/0/501/310", "489/134/0/501/321", "489/134/0/501/332", "489/134/0/501/343", "489/134/0/501/354", "489/134/0/501/365", "489/134/0/501/372", "489/134/0/501/375", "489/134/0/501/378", "489/134/0/501/380", "489/134/0/501/382", "489/134/0/501/384", "489/134/0/501/386", "489/134/0/501/388", "489/134/0/501/389", "489/134/0/501/390", "489/134/0/501/391", "489/134/0/501/393", "489/134/0/501/394", "489/134/0/501/395", "489/134/0/501/396", "489/134/0/501/397", "489/134/0/501/398", "489/134/0/501/399", "489/134/0/501/400", "489/134/0/501/401", "489/134/0/501/403", "489/134/0/501/405", "489/134/0/501/406", "489/134/0/501/407", "489/134/0/501/409", "489/134/0/501/410", "489/134/0/501/411", "489/134/0/501/412", "489/134/0/501/414", "489/134/0/501/416", "489/134/0/501/418", "489/134/0/501/420"], []⟩, none, .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"514/135/16/466/130/470", ⟨2012, 4, 17, by decide +kernel⟩, ⟨["489/134/0/501/384"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/17"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/30"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/30"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/43"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/43"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/54"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/54"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/69"), (some "514/135/456/466/130/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/69"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/81"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨none, (some "514/135/456/466/130/478"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/501/81/130/464"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/81/130/468"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/95"), (some "514/135/456/466/130/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/95"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/106"), (some "514/135/456/466/130/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/106"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/117"), (some "514/135/456/466/130/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/117"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/131"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/131"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/153"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/153"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/164"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "514/135/16/466/130/464"), (some ⟨2012, 4, 17, by decide +kernel⟩), none, .qualified⟩, authorities5, .targetUnresolved, [], 1),
  (⟨(some "489/134/0/501/164/130/468"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/164/130/470"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/164/130/473"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/164/447"), (some "514/138/57/466/271/464"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/164/447"), (some "514/135/16/466/130/464"), (some ⟨2012, 4, 17, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/177"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/177/0"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/177/374"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .remainder⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/177/0"), (some "514/135/388/466/130/468"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/177/130"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/177/271"), (some "514/135/456/466/130/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/177/374"), (some "514/135/388/466/130/464"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .whole⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/189"), (some "514/135/16/466/130/468"), (some ⟨2012, 4, 17, by decide +kernel⟩), none, .whole⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/189"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/202"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/202"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/217"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/217"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/230"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/230"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/242"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/242"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/256"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/256"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/272"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/272"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/287"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/287"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/299"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/299"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/310"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/310"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/321"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/321"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/332"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/332"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/343"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/343"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/354"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/354"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/365"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/365"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/372"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/372"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/375"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/375"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/378"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/378"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/380"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/380"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/382"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/382"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/384"), (some "514/135/16/466/130/470"), (some ⟨2012, 4, 17, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/384"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/386"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/386"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/388"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/388"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/389"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/389"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/390"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/390"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/391"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/391"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/393"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/393"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/394"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/394"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/395"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/395"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/396"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
