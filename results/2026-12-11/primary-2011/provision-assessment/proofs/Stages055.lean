import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/135/254/466/130/473", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/392"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/21/466/130/475", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/500/404"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/206/466/130/473", ⟨2011, 10, 31, by decide +kernel⟩, ⟨["507/134/43/500/419"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/254/466/130/475", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/433"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/21/466/130/477", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/500/447"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/21/466/130/478", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/500/1"], ["507/134/43/500/1/495/30"]⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/374/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/374/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/374/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/392/495/0"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/130"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/271"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/374"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/392"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/404"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/419"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/392/495/433"), (some "508/135/254/466/130/473"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/0"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/404/495/130"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/271"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/374"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/392"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/404"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/419"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/433"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/447"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/1"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/17"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/30"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/43"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/404/495/54"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/69"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/81"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/95"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/106"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/117"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/131"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/153"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/164"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/177"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/189"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/202"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/404/495/217"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/230"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/242"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/256"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/272"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/287"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/299"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/310"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/321"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/332"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/343"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/354"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/404/495/365"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/372"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/375"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/404/495/378"), (some "508/135/21/466/130/475"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/0"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/130"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/271"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/374"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/392"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/404"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/419/495/419"), (some "508/134/206/466/130/473"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/0"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/433/495/130"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/271"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/374"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/392"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/404"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/419"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/433"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/447"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/1"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/17"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/30"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/43"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/433/495/54"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/69"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/81"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/95"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/106"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/117"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/433/495/131"), (some "508/135/254/466/130/475"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/447/495/0"), (some "508/135/21/466/130/477"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/447/495/130"), (some "508/135/21/466/130/477"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/447/495/271"), (some "508/135/21/466/130/477"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/447/495/374"), (some "508/135/21/466/130/477"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/0"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/1/495/130"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/271"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/374"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/392"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/404"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/419"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/433"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/447"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/1"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/17"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/43"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/1/495/54"), (some "508/135/21/466/130/478"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
