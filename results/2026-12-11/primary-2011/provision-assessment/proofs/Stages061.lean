import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/134/206/466/271/478", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/500/95"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"507/134/81/501/32/392/468", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["507/134/81/500/0/495/374", "507/134/81/500/0/495/433/130/468", "507/134/81/500/0/495/433/271/468", "507/134/81/500/0/495/433/392"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"507/134/81/501/32/392/470", ⟨2014, 4, 6, by decide +kernel⟩, ⟨["507/134/81/500/0/495/271", "507/134/81/500/0/495/392", "507/134/81/500/0/495/404"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"502/141/108/466/130", ⟨2019, 7, 1, by decide +kernel⟩, ⟨["507/134/81/501/397", "507/134/81/501/398", "507/134/81/501/399", "507/134/81/501/400", "507/134/81/501/401", "507/134/81/501/403", "507/134/81/501/405", "507/134/81/501/406", "507/134/81/501/407", "507/134/81/501/409", "507/134/81/501/410", "507/134/81/501/411"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/337"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/338"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/339"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/340"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/341"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/344"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/345"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/346"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/347"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/348"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/349"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/350"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/351"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/352"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/355"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/356"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/357"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/358"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/359"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/362"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/363"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/364"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/366"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/368"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/369"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/95/495/0"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/130"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/271"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/374"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/392"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/404"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/419"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/433"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/447"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/1"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/17"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/95/495/30"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/43"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/54"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/69"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/81"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/95"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/106"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/117"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/131"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/153"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/500/95/495/164"), (some "508/134/206/466/271/478"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/81/500/0/495/374"), (some "507/134/81/501/32/392/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "507/134/81/501/32/392/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), none, .whole⟩, authorities2, .targetUnresolved, [], 1),
  (⟨(some "507/134/81/500/0/495/271"), (some "507/134/81/501/32/392/470"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/81/500/0/495/392"), (some "507/134/81/501/32/392/470"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/81/500/0/495/404"), (some "507/134/81/501/32/392/470"), (some ⟨2014, 4, 6, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "507/134/81/501/397"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/398"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/399"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/400"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/401"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/403"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/405"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/406"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/407"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/409"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/410"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/411"), (some "502/141/108/466/130"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/380"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/382"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/384"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "507/134/81/501/386/419"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/388"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/389"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/391"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/393"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/394/404"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/395"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/396"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/24"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/25"), none, (some ⟨2015, 3, 26, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/0"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/130"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/271"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/374"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/392"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/404"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/500/130/495/419"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/433"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/447"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/1"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/17"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/30"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/43"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/54"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/69"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/81"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/95"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/500/130/495/106"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
