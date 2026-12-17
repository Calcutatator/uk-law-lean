import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/134/134/466/130/503", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/500/130"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"514/135/28/466/130/0/497", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/500/271"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"514/135/28/466/130/130/488", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/500/374"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"489/134/374/501/104/0/470", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/500/374/496/463"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"489/134/374/501/104/130/473", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/500/374/496/461", "489/134/374/500/374/496/462"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/500/0/495/419"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/433"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/447"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/1"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/17"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/30"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/43"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/54"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/69"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/0"), (some "514/134/134/466/130/503"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/130"), (some "514/134/134/466/130/503"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/271"), (some "514/134/134/466/130/503"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/500/130/495/374"), (some "514/134/134/466/130/503"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/392"), (some "514/134/134/466/130/503"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/0"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/130"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/271"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/374"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/130/495/392"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/0"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/130"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/271"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/374"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/392"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/500/271/495/404"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/419"), (some "514/135/28/466/130/0/497"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/271/495/0"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/130"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/271"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/374"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/392"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/404"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/271/495/419"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨none, (some "514/135/28/466/130/130/488"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .targetUnresolved, [], 3),
  (⟨none, (some "489/134/374/501/104/0/470"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .targetUnresolved, [], 1),
  (⟨none, (some "489/134/374/501/104/130/473"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .targetUnresolved, [], 2)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "489/134/392/501/0"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/130"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/271"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/374"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/392"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/404"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/419"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/433"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/447"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/1"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/17"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/30"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/43"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/54"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/69"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/81"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/95"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/106"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/117"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/131"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/153"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/164"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/177"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/189"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/202"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/217"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/230"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/242"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/256"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/272"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/287"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/299"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/310"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/321"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/332"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/343"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/354"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/365"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/372"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/375"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/378"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/380"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/382"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/384"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/386"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/388"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/389"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/390"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/391"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/393"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/394"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/395"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/396"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/397"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/398"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/399"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/400"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/401"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/392/501/403"), (some "489/134/392/501/448/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
