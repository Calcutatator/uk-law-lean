import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"508/135/442/466/130/468/482", ⟨2012, 3, 21, by decide +kernel⟩, ⟨["507/134/81/501/12"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/442/466/130/470", ⟨2012, 3, 21, by decide +kernel⟩, ⟨["507/134/81/501/27"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/139/36/466/130", ⟨2016, 12, 23, by decide +kernel⟩, ⟨["507/134/106/501/153"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/413/466/374/464", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/130", "507/134/106/501/271", "507/134/106/501/392", "507/134/106/501/30", "507/134/106/501/43", "507/134/106/501/69", "507/134/106/501/106", "507/134/106/501/117", "507/134/106/501/131", "507/134/106/501/230"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/137/62/466/271", ⟨2014, 6, 4, by decide +kernel⟩, ⟨["507/134/106/501/374"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/413/466/271/464", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/404", "507/134/106/501/433", "507/134/106/501/81/130", "507/134/106/501/177/0", "507/134/106/501/189"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"508/135/261/466/271/464", ⟨2012, 12, 14, by decide +kernel⟩, ⟨["507/134/106/501/419", "507/134/106/501/164"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/136/204/466/271/464", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["507/134/106/501/447"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"508/136/204/466/271/468", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["507/134/106/501/1", "507/134/106/501/17"], []⟩, none, .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/413/466/271/468", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/1"], []⟩, none, .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/413/466/271/470", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/17/0"], []⟩, none, .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"508/135/413/466/374/468", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["507/134/106/501/54", "507/134/106/500/0"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"508/136/204/466/271/470", ⟨2013, 11, 1, by decide +kernel⟩, ⟨["507/134/106/501/81/0"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"508/135/413/466/271/473", ⟨2012, 3, 8, by decide +kernel⟩, ⟨["507/134/106/501/95/0"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/426"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/436"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/437"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/438"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/439"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/440"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/441"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/443"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/445"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/448"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/449"), (some "508/135/442/466/130/468/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/450"), (some "508/135/442/466/130/468/481"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/12"), (some "508/135/442/466/130/468/482"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/81/501/27"), (some "508/135/442/466/130/470"), (some ⟨2012, 3, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "507/134/81/501/0"), (some "508/136/38/466/130/464"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/0"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/130"), (some "508/136/38/466/130/464"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/130"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/271"), (some "508/135/442/466/130/464/480"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/374"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/374"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/392"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/392"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/404"), (some "508/135/442/466/130/464/481"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/419"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/419"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/433"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/433"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/447"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/447"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/1"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/17"), (some "508/136/38/466/130/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/17"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/30"), (some "508/136/38/466/130/470"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/30"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/43"), (some "508/136/38/466/130/470"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/43"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/136/38/466/130/470"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .remainder⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2012, 3, 21, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "507/134/81/501/54/404"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/54/419"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/54/433"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/69/0"), (some "508/135/442/466/130/464/482"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/69/130"), (some "508/135/442/466/130/464/482"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/69/392"), (some "508/135/442/466/130/464/482"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/69/271"), (some "508/135/442/466/130/464/482"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/69/374"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/81"), (some "508/135/442/466/130/464/483"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/95"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/106"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/117"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/131"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/153"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/164"), (some "508/135/442/466/130/464/509"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/177"), (some "508/136/38/466/271/464"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/189"), (some "508/136/38/466/271/464"), (some ⟨2013, 1, 28, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/202"), (some "508/136/38/466/271/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/217"), (some "508/136/38/466/271/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/230"), (some "508/136/38/466/271/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/242"), (some "508/136/38/466/271/468"), (some ⟨2013, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/256"), (some "508/136/38/466/130/473"), (some ⟨2013, 1, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/256"), none, (some ⟨2012, 3, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/272"), (some "508/135/442/466/130/464/510"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/287"), (some "508/135/442/466/130/464/511"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/299"), (some "508/135/442/466/130/464/512"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/310"), (some "508/135/442/466/130/464/484"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/321"), (some "508/135/442/466/130/464/515"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "508/135/442/466/130/464/516"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "507/134/81/501/332/404"), none, (some ⟨2012, 6, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/343"), (some "508/135/442/466/130/464/517"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/365"), (some "508/135/442/466/130/464/518"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/372"), (some "508/135/442/466/130/464/519"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/81/501/375"), (some "508/135/442/466/130/464/520"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/81/501/378"), (some "508/135/442/466/130/464/521"), (some ⟨2012, 3, 21, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/106/501/153"), (some "508/139/36/466/130"), (some ⟨2016, 12, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2016, 12, 23, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/130"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/271"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/374"), (some "508/137/62/466/271"), (some ⟨2014, 6, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2014, 6, 4, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/392"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/404"), (some "508/135/413/466/271/464"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/419"), (some "508/135/261/466/271/464"), (some ⟨2012, 12, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/433"), (some "508/135/413/466/271/464"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/447"), (some "508/136/204/466/271/464"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/1"), (some "508/136/204/466/271/468"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/106/501/1"), (some "508/135/413/466/271/468"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/17/0"), (some "508/136/204/466/271/468"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/106/501/17/0"), (some "508/135/413/466/271/470"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/17/130"), (some "508/136/204/466/271/468"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "507/134/106/501/30"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/43"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/54"), (some "508/135/413/466/374/468"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/69"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/81/0"), (some "508/136/204/466/271/470"), (some ⟨2013, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2013, 11, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/81/130"), (some "508/135/413/466/271/464"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "507/134/106/501/95/0"), (some "508/135/413/466/271/473"), (some ⟨2012, 3, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/106/501/106"), (some "508/135/413/466/374/464"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 2, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
