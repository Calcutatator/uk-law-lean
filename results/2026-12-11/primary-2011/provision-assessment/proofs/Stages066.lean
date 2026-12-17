import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/135/400/466/374/0/478", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/24"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/408/466/433/464", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/131/501/25", "507/134/131/501/32", "507/134/131/500/447", "507/134/131/500/1", "507/134/131/500/17", "507/134/131/500/30"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"508/135/400/466/374/0/479", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/500/30/495/164"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"508/136/263/466/130", ⟨2013, 12, 17, by decide +kernel⟩, ⟨["507/134/131/501/34"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/408/466/433/468", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/131/501/35", "507/134/131/501/37", "507/134/131/501/38", "507/134/131/501/39", "507/134/131/501/40"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/408/466/419/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/41", "507/134/131/501/42", "507/134/131/501/44", "507/134/131/501/45", "507/134/131/501/46", "507/134/131/501/47", "507/134/131/501/48", "507/134/131/501/49", "507/134/131/501/50", "507/134/131/501/51", "507/134/131/501/52", "507/134/131/501/53", "507/134/131/501/55", "507/134/131/501/56", "507/134/131/501/58", "507/134/131/500/43"], []⟩, (some [.england, .wales]), .remainder⟩,
  ⟨"508/135/408/466/419/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/41/0", "507/134/131/501/41/271", "507/134/131/501/41/374", "507/134/131/501/41/392", "507/134/131/501/41/404"], []⟩, (some [.scotland]), .remainder⟩,
  ⟨"508/135/408/466/419/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/42"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/65/466/271", ⟨2012, 6, 18, by decide +kernel⟩, ⟨["507/134/131/501/63", "507/134/131/501/64", "507/134/131/501/66"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities8 : List StartAuthority := [⟨"508/135/400/466/374/0/487", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/66/0", "507/134/131/501/66/404"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/400/466/374/0/488", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/70"], ["507/134/131/501/70/271"]⟩, (some [.england, .wales]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/3/466/404", ⟨2013, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/70/271"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/400/466/374/0/490", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/71", "507/134/131/501/72"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"508/135/65/466/130/478", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["507/134/131/501/73"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"508/135/408/466/404/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/74", "507/134/131/501/75", "507/134/131/501/76", "507/134/131/501/77", "507/134/131/501/78", "507/134/131/501/80", "507/134/131/501/82", "507/134/131/501/83"], []⟩, (some [.england, .wales]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/443/404"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 2),
  (⟨(some "507/134/131/501/448"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/449"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/450"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/452"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/453"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/454"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/455"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/457"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/458"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/460"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/2"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/5"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/8"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/9/0"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/9/130"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/11"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/12/0"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/12/130"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/12/271"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/24"), (some "508/135/400/466/374/0/478"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/25"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/25"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/25"), (some "508/135/408/466/433/464"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/25"), (some "508/135/400/466/374/0/479"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/32"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/32"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/32"), (some "508/135/408/466/433/464"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/32"), (some "508/135/400/466/374/0/479"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/34"), (some "508/136/263/466/130"), (some ⟨2013, 12, 17, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities4, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/131/501/35"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/37/0"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/37/271"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/37/130"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/37/130"), (some "508/135/400/466/374/0/480"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/38"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/39"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/40"), (some "508/135/408/466/433/468"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/41/130"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/41/130"), (some "508/135/400/466/130/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/42"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/42"), (some "508/135/400/466/130/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/44"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/45"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/46"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/47"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/48"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/49"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/50"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/51"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/52/392"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/52/392"), (some "508/135/400/466/130/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/53"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/55"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/56"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/58/0"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/58/130"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/58/374"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/58/271"), (some "508/135/408/466/419/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/58/271"), (some "508/135/400/466/130/473"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/63"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/63"), (some "508/135/400/466/374/0/485"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/64"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/64"), (some "508/135/400/466/374/0/486"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/66/0"), (some "508/135/400/466/374/0/487"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/66/404"), (some "508/135/400/466/374/0/487"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/66/130"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/66/271"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/66/374"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/66/392"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/66/130"), (some "508/135/400/466/374/0/486"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/66/271"), (some "508/135/400/466/374/0/486"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/66/374"), (some "508/135/400/466/374/0/486"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/66/392"), (some "508/135/400/466/374/0/486"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/66/419"), (some "508/135/65/466/271"), (some ⟨2012, 6, 18, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/67"), none, (some ⟨2012, 11, 9, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/68"), none, (some ⟨2012, 11, 9, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/135/400/466/374/0/488"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities9, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/70/271"), (some "508/135/3/466/404"), (some ⟨2013, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/71"), (some "508/135/400/466/374/0/490"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/72"), (some "508/135/400/466/374/0/490"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities11, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/73"), (some "508/135/65/466/130/478"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .remainder⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/73"), (some "508/135/400/466/374/0/493"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/74"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/74"), (some "508/135/400/466/374/0/494"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/75"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/76"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/77"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/78"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/78"), (some "508/135/400/466/374/0/497"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/80"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/82"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/83"), (some "508/135/408/466/404/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
