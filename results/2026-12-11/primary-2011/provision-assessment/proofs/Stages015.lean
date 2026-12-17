import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/135/456/466/130/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/0", "489/134/0/500/374", "489/134/0/500/30"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/388/466/130/468", ⟨2012, 1, 10, by decide +kernel⟩, ⟨["489/134/0/500/374/495/0", "489/134/0/500/374/495/392", "489/134/0/500/374/495/1", "489/134/0/500/374/495/17"], []⟩, none, .whole⟩,
  ⟨"514/135/388/466/130/468", ⟨2012, 1, 10, by decide +kernel⟩, ⟨["489/134/0/501/177/0"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"514/135/456/466/130/485", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["489/134/0/500/392", "489/134/0/500/404", "489/134/0/500/419", "489/134/0/500/433", "489/134/0/500/447"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"514/138/57/466/271/479", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/500/1"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"514/136/293/466/130/486", ⟨2014, 1, 7, by decide +kernel⟩, ⟨["489/134/0/500/17"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/271/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/271/495/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/130"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/271"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/374"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/404"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/419"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/433"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/447"), (some "514/135/456/466/130/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/374/495/0"), (some "514/135/388/466/130/468"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/392"), (some "514/135/388/466/130/468"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/1"), (some "514/135/388/466/130/468"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/17"), (some "514/135/388/466/130/468"), (some ⟨2012, 1, 10, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/374/495/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/1"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/374/495/17"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/392/495/0"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/392/495/130"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/392/495/271"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨none, (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .targetUnresolved, [], 3),
  (⟨(some "489/134/0/500/392/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/392/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/392/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/404/495/0"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/404/495/130"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/404/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/404/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/419/495/0"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/419/495/130"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/419/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/419/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/0"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/130"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/271"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/374"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/392"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/404"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/433/495/419"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/433/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/447"), (some "514/135/456/466/130/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/0"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/130"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/1/495/271"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/374"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/392"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/404"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/419"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/433"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/447"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/1"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/17"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/30"), (some "514/138/57/466/271/479"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/500/1/495/0"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/130"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/1/495/271"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/374"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/392"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/404"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/419"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/433"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/447"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/1"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/17"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/1/495/30"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/0"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/130"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/500/17/495/271"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/374"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/392"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/404"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/419"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/433"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/1"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/17"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/30"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/43"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/54"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/500/17/495/69"), (some "514/136/293/466/130/486"), (some ⟨2014, 1, 7, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
