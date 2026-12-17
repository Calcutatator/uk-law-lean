import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/254/466/130/477", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/17"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"508/135/254/466/130/478", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/54"], []⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/206/466/271/477", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/500/54/495/0", "507/134/43/500/54/495/130", "507/134/43/500/54/495/271"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/254/466/130/479", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/69"], []⟩, none, .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/17/495/374"), (some "508/135/254/466/130/477"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/17/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/17/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/17/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/17/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/30/495/433"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/447"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/1"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/30/495/17"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/43/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/374"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/392"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/54/495/404"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/419"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/433"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/447"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/1"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/17"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/30"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/43"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/54"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/69"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/81"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/95"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/54/495/106"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/117"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/131"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/153"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/164"), (some "508/135/254/466/130/478"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/54/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/433/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/433/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/433/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/54/495/0"), (some "508/134/206/466/271/477"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/500/54/495/130"), (some "508/134/206/466/271/477"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/54/495/271"), (some "508/134/206/466/271/477"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/500/69/495/0"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/130"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/271"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/374"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/392"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/404"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/419"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/433"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/447"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/1"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/17"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/69/495/30"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/43"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/54"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/69"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/81"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/95"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/106"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/117"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/131"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/153"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/164"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/177"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/69/495/202"), (some "508/135/254/466/130/479"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/69/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/433"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/447"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/1"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/17"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/69/495/30"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/43"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/54"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/69"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/81"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/95"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/106"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/117"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/131"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/153"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/164"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/69/495/177"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
