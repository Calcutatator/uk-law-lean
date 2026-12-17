import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/21/466/130/468", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/501/393", "507/134/43/501/394", "507/134/43/501/395", "507/134/43/501/396", "507/134/43/501/397", "507/134/43/501/398", "507/134/43/501/399", "507/134/43/501/400", "507/134/43/501/403", "507/134/43/501/405", "507/134/43/501/406", "507/134/43/501/407", "507/134/43/501/409", "507/134/43/501/410", "507/134/43/501/411", "507/134/43/501/412", "507/134/43/501/414", "507/134/43/501/416", "507/134/43/501/418", "507/134/43/501/420", "507/134/43/501/421", "507/134/43/501/422", "507/134/43/501/424", "507/134/43/501/425", "507/134/43/501/426", "507/134/43/501/427"], []⟩, none, .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"508/135/21/466/130/470", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/501/428"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/134/206/466/271/464", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/501/429"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"508/134/206/466/130/468", ⟨2011, 10, 31, by decide +kernel⟩, ⟨["507/134/43/501/431"], ["507/134/43/501/431/130"]⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"508/135/254/466/130/464", ⟨2012, 11, 22, by decide +kernel⟩, ⟨["507/134/43/501/0", "507/134/43/501/130", "507/134/43/501/271", "507/134/43/501/374", "507/134/43/501/392", "507/134/43/501/404", "507/134/43/501/419", "507/134/43/501/433", "507/134/43/501/447", "507/134/43/501/1", "507/134/43/501/17", "507/134/43/501/30", "507/134/43/501/43", "507/134/43/501/54", "507/134/43/501/69", "507/134/43/501/81", "507/134/43/501/95", "507/134/43/501/106", "507/134/43/501/117", "507/134/43/501/131", "507/134/43/501/153", "507/134/43/501/164", "507/134/43/501/177", "507/134/43/501/189", "507/134/43/501/202", "507/134/43/501/217", "507/134/43/501/230", "507/134/43/501/242", "507/134/43/501/256", "507/134/43/501/272", "507/134/43/501/287", "507/134/43/501/299", "507/134/43/501/310", "507/134/43/501/321", "507/134/43/501/332", "507/134/43/501/343", "507/134/43/501/354", "507/134/43/501/365", "507/134/43/501/372", "507/134/43/501/375", "507/134/43/501/378", "507/134/43/501/380", "507/134/43/501/382", "507/134/43/501/384", "507/134/43/501/386", "507/134/43/501/388", "507/134/43/501/389", "507/134/43/501/390", "507/134/43/501/391", "507/134/43/501/393", "507/134/43/501/394", "507/134/43/501/395", "507/134/43/501/396", "507/134/43/501/397", "507/134/43/501/398", "507/134/43/501/399", "507/134/43/501/400", "507/134/43/501/403", "507/134/43/501/405", "507/134/43/501/406", "507/134/43/501/407", "507/134/43/501/409", "507/134/43/501/410", "507/134/43/501/411", "507/134/43/501/412", "507/134/43/501/414", "507/134/43/501/416", "507/134/43/501/418", "507/134/43/501/420", "507/134/43/501/421", "507/134/43/501/422", "507/134/43/501/424", "507/134/43/501/425", "507/134/43/501/426", "507/134/43/501/427", "507/134/43/501/428", "507/134/43/501/429", "507/134/43/501/431", "507/134/43/501/434", "507/134/43/501/435", "507/134/43/501/436", "507/134/43/501/437", "507/134/43/501/438", "507/134/43/501/439", "507/134/43/501/440", "507/134/43/501/441", "507/134/43/501/443", "507/134/43/501/445", "507/134/43/501/448", "507/134/43/501/449", "507/134/43/501/450", "507/134/43/501/452", "507/134/43/501/453", "507/134/43/501/454", "507/134/43/501/455", "507/134/43/501/457", "507/134/43/501/458", "507/134/43/501/460", "507/134/43/501/2", "507/134/43/501/4", "507/134/43/501/5"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := []
private def authorities6 : List StartAuthority := [⟨"508/134/206/466/271/468", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/501/434"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"508/134/275/466/130/470", ⟨2011, 12, 15, by decide +kernel⟩, ⟨["507/134/43/501/436/0", "507/134/43/501/436/30"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"508/134/206/466/271/470", ⟨2011, 11, 15, by decide +kernel⟩, ⟨["507/134/43/501/454"], []⟩, none, .qualified⟩]
private def authorities9 : List StartAuthority := [⟨"508/134/206/466/130/470", ⟨2011, 10, 31, by decide +kernel⟩, ⟨["507/134/43/501/458"], []⟩, none, .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"508/135/21/466/130/473", ⟨2012, 4, 25, by decide +kernel⟩, ⟨["507/134/43/501/6", "507/134/43/501/7", "507/134/43/501/8", "507/134/43/501/9", "507/134/43/501/11", "507/134/43/501/12", "507/134/43/501/14", "507/134/43/501/18", "507/134/43/501/19", "507/134/43/501/20", "507/134/43/501/22", "507/134/43/501/23", "507/134/43/501/24", "507/134/43/501/25", "507/134/43/501/26", "507/134/43/501/27", "507/134/43/501/31", "507/134/43/501/34", "507/134/43/501/35", "507/134/43/501/37"], []⟩, none, .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/446/466/130/464", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/8/0", "507/134/43/501/8/271"], []⟩, none, .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"508/135/446/466/130/468", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/9/0", "507/134/43/501/9/130", "507/134/43/501/9/374", "507/134/43/501/9/404"], []⟩, none, .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"508/135/446/466/130/470", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/11/0", "507/134/43/501/11/271"], []⟩, none, .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"508/135/446/466/130/473", ⟨2012, 3, 22, by decide +kernel⟩, ⟨["507/134/43/501/12/0", "507/134/43/501/12/271"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/421"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/422"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/424"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/425"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/426"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/427"), (some "508/135/21/466/130/468"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/428"), (some "508/135/21/466/130/470"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 25, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/429"), (some "508/134/206/466/271/464"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1),
  (⟨none, (some "508/134/206/466/130/468"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "507/134/43/501/431/130"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/431/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/434"), (some "508/134/206/466/271/468"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 11, 15, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/435/464"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/436/0"), (some "508/134/275/466/130/470"), (some ⟨2011, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/436/30"), (some "508/134/275/466/130/470"), (some ⟨2011, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 12, 15, by decide +kernel⟩], 1),
  (⟨(some "507/134/43/501/436/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/271"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/419"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/433"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/447"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/436/1"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/436/17"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/437/271"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/438"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/439"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/440"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/441"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/443"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/443"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/445"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/448"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/449"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/450"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/452"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/453"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/454"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/454"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/454"), (some "508/134/206/466/271/470"), (some ⟨2011, 11, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/455"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/455"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/457/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/457/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/457/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/457/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/457/271"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/458"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/458"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/458"), (some "508/134/206/466/130/470"), (some ⟨2011, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/460"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/460"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/2"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/4"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/5/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/5/374"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/5/392"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/501/5/404"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/5/130"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/5/271"), (some "508/135/254/466/130/464"), (some ⟨2012, 11, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/6"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/7"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/8/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/8/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/8/0"), (some "508/135/446/466/130/464"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/8/271"), (some "508/135/446/466/130/464"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .targetUnresolved, [], 4),
  (⟨(some "507/134/43/501/9/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/130"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/374"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/9/404"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/0"), (some "508/135/446/466/130/468"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/130"), (some "508/135/446/466/130/468"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/374"), (some "508/135/446/466/130/468"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/404"), (some "508/135/446/466/130/468"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/392"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/9/419"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/11/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/11/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/11/0"), (some "508/135/446/466/130/470"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/11/271"), (some "508/135/446/466/130/470"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/501/12/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/271"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/0"), (some "508/135/446/466/130/473"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/271"), (some "508/135/446/466/130/473"), (some ⟨2012, 3, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/130"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/374"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/12/392"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/14"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/18"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/19"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/20"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/43/501/22/0"), (some "508/135/21/466/130/473"), (some ⟨2012, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
