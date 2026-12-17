import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/413/466/374/464", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/130", "507/134/106/501/271", "507/134/106/501/392", "507/134/106/501/30", "507/134/106/501/43", "507/134/106/501/69", "507/134/106/501/106", "507/134/106/501/117", "507/134/106/501/131", "507/134/106/501/230"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/261/466/271/464", ⟨2012, 12, 14, by decide +kernel⟩, ⟨["507/134/106/501/419", "507/134/106/501/164"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/413/466/271/464", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/404", "507/134/106/501/433", "507/134/106/501/81/130", "507/134/106/501/177/0", "507/134/106/501/189"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/136/430/466/271", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["507/134/106/501/202"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/413/466/374/470", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/217", "507/134/106/500/130"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/413/466/271/475", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/256"], []⟩, none, .qualified⟩,
  ⟨"508/135/413/466/271/475", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/500/271/495/177"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/413/466/374/473", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/256", "507/134/106/500/271"], []⟩, none, .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"508/136/204/466/271/473", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["507/134/106/500/374/495/271/0", "507/134/106/500/374/495/271/130", "507/134/106/500/374/495/271/374", "507/134/106/500/374/495/374", "507/134/106/500/374/495/433", "507/134/106/500/374/495/1", "507/134/106/500/374/495/17", "507/134/106/500/374/495/30", "507/134/106/500/374/495/43"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/135/261/466/271/468", ⟨2012, 12, 14, by decide +kernel⟩, ⟨["507/134/106/500/374/495/392", "507/134/106/500/374/495/404", "507/134/106/500/374/495/419"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/413/466/271/477", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/272/0"], []⟩, none, .qualified⟩,
  ⟨"508/135/413/466/271/477", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/500/374/495/54", "507/134/106/500/374/495/69"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/413/466/374/475", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/500/374/495/0", "507/134/106/500/374/495/130", "507/134/106/500/374/495/447"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := []
private def authorities12 : List StartAuthority := [⟨"508/135/413/466/271/478", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/272/130"], []⟩, none, .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"508/135/413/466/374/468", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/54", "507/134/106/500/0"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"508/138/415/466/130", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["507/134/117/501/419"], []⟩, none, .remainder⟩]
private def authorities15 : List StartAuthority := [⟨"508/135/92/466/130/0/464", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/374"], []⟩, none, .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"508/135/92/466/130/130/464", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/392"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"508/135/92/466/130/0/468", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/404"], []⟩, none, .remainder⟩]
private def authorities18 : List StartAuthority := [⟨"508/135/92/466/130/0/470", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/17"], []⟩, none, .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"508/135/92/466/130/0/473", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/54"], []⟩, none, .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"508/135/92/466/130/0/475", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/69"], []⟩, none, .remainder⟩]
private def authorities21 : List StartAuthority := [⟨"508/135/92/466/130/130/468", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/81"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"508/135/92/466/130/130/470", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/95"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"508/135/92/466/271/464", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["507/134/117/501/164"], []⟩, none, .qualified⟩]
private def authorities24 : List StartAuthority := [⟨"508/135/92/466/130/130/473", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["507/134/117/501/343"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"508/135/92/466/271/468/480", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["507/134/117/500/374/495/0"], []⟩, none, .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"508/135/92/466/271/468/481", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["507/134/117/500/374/495/130", "507/134/117/500/374/495/271", "507/134/117/500/374/495/374", "507/134/117/500/374/495/392", "507/134/117/500/374/495/404", "507/134/117/500/374/495/419", "507/134/117/500/374/495/433", "507/134/117/500/374/495/447", "507/134/117/500/374/495/1", "507/134/117/500/374/495/17", "507/134/117/500/374/495/30", "507/134/117/500/374/495/43"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/501/117"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/131"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/164"), (some "508/135/261/466/271/464"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/177/0"), (some "508/135/413/466/271/464"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/189"), (some "508/135/413/466/271/464"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/202"), (some "508/136/430/466/271"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/217"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/230"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/256"), (some "508/135/413/466/271/475"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/256"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/272/0"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/272/0"), (some "508/135/261/466/271/468"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/501/272/0"), (some "508/135/413/466/271/477"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/272/0"), (some "508/135/413/466/374/475"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/272/130"), (some "508/136/204/466/271/475"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/106/501/272/130"), (some "508/135/261/466/271/470"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/106/501/272/130"), (some "508/135/413/466/271/478"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/272/130"), (some "508/135/413/466/374/477"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/106/500/0"), (some "508/135/413/466/374/468"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/0"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/130"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/271"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/374"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/392"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/500/130/495/404"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/419"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/433"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/447"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/1"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/130/495/17"), (some "508/135/413/466/374/470"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/177"), (some "508/135/413/466/271/475"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/271/495/0"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/130"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/271"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/374"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/392"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/500/271/495/404"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/419"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/433"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/447"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/1"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/17"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/30"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/43"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/54"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/69"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/81"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/95"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/500/271/495/106"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/117"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/131"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/153"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/164"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/271/495/189"), (some "508/135/413/466/374/473"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/374/495/271/0"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/271/130"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/271/374"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/374"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/433"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/1"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/500/374/495/17"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/30"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/43"), (some "508/136/204/466/271/473"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/392"), (some "508/135/261/466/271/468"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/404"), (some "508/135/261/466/271/468"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/419"), (some "508/135/261/466/271/468"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/54"), (some "508/135/413/466/271/477"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/69"), (some "508/135/413/466/271/477"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/0"), (some "508/135/413/466/374/475"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/130"), (some "508/135/413/466/374/475"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/374/495/447"), (some "508/135/413/466/374/475"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/500/392"), (some "508/136/204/466/271/475"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/500/392"), (some "508/135/261/466/271/470"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/106/500/392"), (some "508/135/413/466/271/478"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/500/392"), (some "508/135/413/466/374/477"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/117/501/419"), (some "508/138/415/466/130"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities14, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/374"), (some "508/135/92/466/130/0/464"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities15, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/392"), (some "508/135/92/466/130/130/464"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities16, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/404"), (some "508/135/92/466/130/0/468"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities17, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/17"), (some "508/135/92/466/130/0/470"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities18, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/54"), (some "508/135/92/466/130/0/473"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities19, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/69"), (some "508/135/92/466/130/0/475"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities20, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/81"), (some "508/135/92/466/130/130/468"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities21, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/117/501/95"), (some "508/135/92/466/130/130/470"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities22, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/117/501/164"), (some "508/135/92/466/271/464"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/501/343"), (some "508/135/92/466/130/130/473"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2012, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/0"), (some "508/135/92/466/271/468/480"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "507/134/117/500/374/495/130"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/271"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/374"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/392"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/404"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/419"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/433"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/447"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/117/500/374/495/1"), (some "508/135/92/466/271/468/481"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
