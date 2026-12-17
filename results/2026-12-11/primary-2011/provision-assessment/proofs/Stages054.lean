import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/21/466/130/473", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/501/6", "507/134/43/501/7", "507/134/43/501/8", "507/134/43/501/9", "507/134/43/501/11", "507/134/43/501/12", "507/134/43/501/14", "507/134/43/501/18", "507/134/43/501/19", "507/134/43/501/20", "507/134/43/501/22", "507/134/43/501/23", "507/134/43/501/24", "507/134/43/501/25", "507/134/43/501/26", "507/134/43/501/27", "507/134/43/501/31", "507/134/43/501/34", "507/134/43/501/35", "507/134/43/501/37"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/446/466/130/475", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/22/0", "507/134/43/501/22/271"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/446/466/130/477", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/23/0", "507/134/43/501/23/419"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"508/135/446/466/130/478", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/24/0", "507/134/43/501/24/130"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/446/466/130/479", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/27/0", "507/134/43/501/27/271"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/227/466/130/464", ⟨2012, 10, 31, by decide +kernel⟩, ⟨["507/134/43/501/29"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/227/466/130/468", ⟨2012, 10, 31, by decide +kernel⟩, ⟨["507/134/43/501/38", "507/134/43/501/39", "507/134/43/501/40", "507/134/43/501/41", "507/134/43/501/42", "507/134/43/501/44", "507/134/43/501/45", "507/134/43/501/46", "507/134/43/501/47", "507/134/43/501/48", "507/134/43/501/49", "507/134/43/501/50", "507/134/43/501/51", "507/134/43/501/52", "507/134/43/501/53"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/227/466/130/470", ⟨2012, 10, 31, by decide +kernel⟩, ⟨["507/134/43/501/55"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/134/247/466/130/464", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/56/0"], []⟩, none, .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"508/134/247/466/271", ⟨2012, 3, 30, by decide +kernel⟩, ⟨["507/134/43/501/56/0"], []⟩, none, .remainder⟩,
  ⟨"508/134/247/466/271", ⟨2012, 3, 30, by decide +kernel⟩, ⟨["507/134/43/501/56/130"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"508/134/247/466/130/468", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/58"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"508/134/247/466/130/470", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/60"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"508/134/247/466/130/473", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/61"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"508/134/247/466/130/475", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/63"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"508/134/247/466/130/477", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/64"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"508/134/247/466/130/478", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/66"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"508/134/247/466/130/479", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/67"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"508/134/247/466/130/480", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/68"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"508/134/247/466/130/485", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/70/0", "507/134/43/501/70/271"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"508/134/247/466/130/486", ⟨2011, 12, 19, by decide +kernel⟩, ⟨["507/134/43/501/70/130"], []⟩, (some [.england]), .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"508/134/206/466/271/473", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/501/71"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"508/134/206/466/271/475", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/501/72"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"508/135/254/466/130/468", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/0"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"508/135/254/466/130/470", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/500/130"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/22/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/22/0"), (some "508/135/446/466/130/475"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/22/271"), (some "508/135/446/466/130/475"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/23/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/23/419"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/23/0"), (some "508/135/446/466/130/477"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/23/419"), (some "508/135/446/466/130/477"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/24/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/24/130"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/24/0"), (some "508/135/446/466/130/478"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/24/130"), (some "508/135/446/466/130/478"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/24/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/24/374"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/25"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/26"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/0"), (some "508/135/446/466/130/479"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/271"), (some "508/135/446/466/130/479"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/130"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/374"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/27/392"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/29"), (some "508/135/227/466/130/464"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/31"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/34"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/35"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/37"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/38"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/39"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/40"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/41"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/42"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/44"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/45"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/46"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/47"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/48"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/49"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/50"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/51"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/52"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/53"), (some "508/135/227/466/130/468"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/55"), (some "508/135/227/466/130/470"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/56/0"), (some "508/134/247/466/130/464"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/56/0"), (some "508/134/247/466/271"), (some ⟨2012, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/43/501/56/130"), (some "508/134/247/466/271"), (some ⟨2012, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/58"), (some "508/134/247/466/130/468"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/60"), (some "508/134/247/466/130/470"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/61"), (some "508/134/247/466/130/473"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/63"), (some "508/134/247/466/130/475"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/64"), (some "508/134/247/466/130/477"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/66"), (some "508/134/247/466/130/478"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/67"), (some "508/134/247/466/130/479"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/68"), (some "508/134/247/466/130/480"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/70/0"), (some "508/134/247/466/130/485"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/70/271"), (some "508/134/247/466/130/485"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2011, 12, 19, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/70/130"), (some "508/134/247/466/130/486"), (some ⟨2011, 12, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/71"), (some "508/134/206/466/271/473"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/72"), (some "508/134/206/466/271/475"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/500/0/495/0"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/0/495/130"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/271"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/374"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/392"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/404"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/419"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/433"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/447"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/1"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/17"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/30"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/43"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/0/495/54"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/69"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/0/495/81"), (some "508/135/254/466/130/468"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/0"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/130"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/271"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/374"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/392"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/404"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/419"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/433"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/130/495/447"), (some "508/135/254/466/130/470"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/271/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/433"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/271/495/447"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/374/495/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/374/495/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities24, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/374/495/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
