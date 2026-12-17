import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/400/466/374/0/464", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/69", "507/134/131/501/81", "507/134/131/501/95", "507/134/131/501/106", "507/134/131/501/117", "507/134/131/501/131"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"508/134/255/466/130/473", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/131"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/3/466/374/464", ⟨2012, 5, 4, by decide +kernel⟩, ⟨["507/134/131/501/153", "507/134/131/501/164"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"508/134/255/466/130/475", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/153", "507/134/131/500/130"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"508/134/255/466/130/479", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/500/271/495/420"], []⟩, none, .whole⟩,
  ⟨"508/134/255/466/130/479", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/164"], []⟩, none, .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/400/466/374/0/473", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/189"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/65/466/392/464", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["507/134/131/501/217", "507/134/131/500/374"], []⟩, (some [.england, .wales]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"508/135/408/466/404/479", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/500/374/495/0", "507/134/131/500/374/495/130", "507/134/131/500/374/495/271", "507/134/131/500/374/495/95", "507/134/131/500/374/495/396", "507/134/131/500/374/495/397"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"508/135/65/466/392/468", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["507/134/131/501/230"], ["507/134/131/501/230/404/486"]⟩, (some [.england, .wales]), .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/65/466/392/470", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["507/134/131/501/242", "507/134/131/501/256", "507/134/131/501/272", "507/134/131/501/287", "507/134/131/501/299", "507/134/131/501/310", "507/134/131/501/321"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/65/466/130/477", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["507/134/131/501/332"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"508/135/400/466/374/0/475", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/343/464"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"514/135/121/466/130/464", ⟨2012, 1, 31, by decide +kernel⟩, ⟨["507/134/131/501/365", "507/134/131/501/372", "507/134/131/501/375", "507/134/131/501/378", "507/134/131/501/380", "507/134/131/501/382"], []⟩, (some [.wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"514/135/444/466/271/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/388"], []⟩, (some [.wales]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"508/135/408/466/392/464", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/388"], []⟩, (some [.england]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"508/135/3/466/392", ⟨2012, 5, 31, by decide +kernel⟩, ⟨["507/134/131/501/390", "507/134/131/501/391", "507/134/131/501/393", "507/134/131/501/394", "507/134/131/501/395", "507/134/131/501/396", "507/134/131/501/397", "507/134/131/501/398", "507/134/131/501/399", "507/134/131/501/400"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"508/135/400/466/271/464", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/416"], []⟩, (some [.england]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"514/135/121/466/130/468", ⟨2012, 1, 31, by decide +kernel⟩, ⟨["507/134/131/501/418"], []⟩, (some [.wales]), .whole⟩]
private def authorities19 : List StartAuthority := [⟨"508/135/408/466/392/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/418"], []⟩, (some [.england]), .remainder⟩]
private def authorities20 : List StartAuthority := [⟨"508/135/400/466/271/468", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/418/0", "507/134/131/501/418/130", "507/134/131/501/418/271", "507/134/131/501/418/374", "507/134/131/501/418/392", "507/134/131/501/418/404", "507/134/131/501/418/419"], []⟩, (some [.england]), .qualified⟩]
private def authorities21 : List StartAuthority := [⟨"508/134/255/466/130/477", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/418/433"], []⟩, (some [.england]), .whole⟩]
private def authorities22 : List StartAuthority := [⟨"508/135/400/466/374/0/477", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/420"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities23 : List StartAuthority := [⟨"508/134/255/466/130/478", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/422", "507/134/131/501/424", "507/134/131/501/425", "507/134/131/501/426", "507/134/131/501/427", "507/134/131/501/428", "507/134/131/501/429", "507/134/131/501/431"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"508/135/65/466/374", ⟨2012, 6, 27, by decide +kernel⟩, ⟨["507/134/131/501/435", "507/134/131/501/436", "507/134/131/501/437", "507/134/131/501/438", "507/134/131/501/439"], []⟩, (some [.england, .wales]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/131"), (some "508/135/400/466/374/0/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/131"), (some "508/134/255/466/130/473"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/153"), (some "508/135/3/466/374/464"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .remainder⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/153"), (some "508/135/408/466/130/464"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/153"), (some "508/135/400/466/374/0/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/153"), (some "508/134/255/466/130/475"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/164"), (some "508/135/3/466/374/464"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .remainder⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/164"), (some "508/135/408/466/130/468"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/164"), (some "508/135/400/466/374/0/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/164"), (some "508/134/255/466/130/479"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/189"), (some "508/135/400/466/374/0/473"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/217"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/217"), (some "508/135/65/466/130/479"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/217"), (some "508/135/65/466/392/464"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/217"), (some "508/135/408/466/404/479"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/217"), (some "508/135/400/466/392/0/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/135/65/466/130/464"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨none, (some "508/135/65/466/392/468"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities9, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/242"), (some "508/135/65/466/130/468"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/242"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/256"), (some "508/135/65/466/130/470"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/256"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/272"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/272"), (some "508/135/400/466/392/0/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/287/1"), (some "508/135/65/466/130/473"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/287/1"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/299"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/310"), (some "508/135/65/466/130/475"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/310"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/321"), (some "508/135/65/466/392/470"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/332"), (some "508/135/65/466/130/477"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/343"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/343"), (some "508/135/400/466/374/0/475"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/365"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2),
  (⟨(some "507/134/131/501/372"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/375"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2),
  (⟨(some "507/134/131/501/378"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2),
  (⟨(some "507/134/131/501/380"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2),
  (⟨(some "507/134/131/501/382"), (some "514/135/121/466/130/464"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 2),
  (⟨(some "507/134/131/501/388"), (some "514/135/444/466/271/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/388"), (some "508/135/408/466/392/464"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/390"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/391"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/393"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/394"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/395"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/396"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/397"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/398"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/399"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/400"), (some "508/135/3/466/392"), (some ⟨2012, 5, 31, by decide +kernel⟩), none, .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/416"), (some "508/135/400/466/271/464"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/0"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/130"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/271"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/374"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/392"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/404"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/418/419"), (some "508/135/408/466/392/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/0"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/130"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/271"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/374"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/392"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/404"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/419"), (some "514/135/121/466/130/468"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/0"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/130"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/271"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/374"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/418/392"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/404"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/419"), (some "508/135/400/466/271/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/418/433"), (some "508/134/255/466/130/477"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/420"), (some "508/135/400/466/374/0/477"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/422"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/424"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/425"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/426"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/427"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/428"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/429"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/431"), (some "508/134/255/466/130/478"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/435"), (some "508/135/65/466/374"), (some ⟨2012, 6, 27, by decide +kernel⟩), none, .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/436"), (some "508/135/65/466/374"), (some ⟨2012, 6, 27, by decide +kernel⟩), none, .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/437"), (some "508/135/65/466/374"), (some ⟨2012, 6, 27, by decide +kernel⟩), none, .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/438"), (some "508/135/65/466/374"), (some ⟨2012, 6, 27, by decide +kernel⟩), none, .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/439"), (some "508/135/65/466/374"), (some ⟨2012, 6, 27, by decide +kernel⟩), none, .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/441"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/443/0"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/443/130"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/443/271"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/443/374"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/443/392"), (some "508/135/193/466/130"), (some ⟨2012, 9, 21, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
