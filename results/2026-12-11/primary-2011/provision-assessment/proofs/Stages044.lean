import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/134/213/466/392", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/374/496/130", "507/134/374/501/17", "507/134/374/501/30", "507/134/374/501/43", "507/134/374/501/54", "507/134/374/501/69", "507/134/374/501/81", "507/134/374/501/95", "507/134/374/501/106", "507/134/374/501/117", "507/134/374/501/131", "507/134/374/501/153", "507/134/374/501/164", "507/134/374/501/177", "507/134/374/501/189", "507/134/374/501/202", "507/134/374/501/217", "507/134/374/501/230"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"508/134/213/466/271/464", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/43"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/213/466/271/468", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/95"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"508/134/213/466/130/464", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/501/117"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/134/213/466/130/468", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/501/131/0", "507/134/374/501/131/130"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/134/213/466/130/470", ⟨2011, 11, 1, by decide +kernel⟩, ⟨["507/134/374/501/131/271"], []⟩, none, .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"508/134/213/466/271/470", ⟨2012, 1, 1, by decide +kernel⟩, ⟨["507/134/374/501/131/271", "507/134/374/500/130"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/0/495/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/0/495/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/130/495/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/130/495/43"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/271/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/43"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/271/495/54"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/374/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/43"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/54"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/374/495/69"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/392/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/392/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/392/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/419"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/271/500/404/495/1"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/17"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/404/495/30"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/0"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/130"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/271"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/374"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/392"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/419/495/404"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/433"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/271/500/447"), (some "505/135/0/466/130"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/0"), none, (some ⟨2011, 3, 23, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/501/130"), none, (some ⟨2011, 3, 23, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/271"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/374"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/392"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/404"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/419"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/433"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/447"), none, (some ⟨2011, 4, 4, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/1"), none, (some ⟨2011, 3, 23, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/374/501/17"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/30"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/43"), (some "508/134/213/466/271/464"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/374/501/54"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/69"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/81"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/95"), (some "508/134/213/466/271/468"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/95"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/106"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/117"), (some "508/134/213/466/130/464"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/131/0"), (some "508/134/213/466/130/468"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/131/130"), (some "508/134/213/466/130/468"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/131/271"), (some "508/134/213/466/130/470"), (some ⟨2011, 11, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/131/271"), (some "508/134/213/466/271/470"), (some ⟨2012, 1, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/374/501/153"), (some "508/134/213/466/392"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
