import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/138/57/466/271/468", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/496/374", "489/134/0/501/202", "489/134/0/501/217", "489/134/0/501/230", "489/134/0/501/242", "489/134/0/501/256", "489/134/0/501/272", "489/134/0/501/287", "489/134/0/501/299", "489/134/0/501/310", "489/134/0/501/321", "489/134/0/501/332", "489/134/0/501/343", "489/134/0/501/354", "489/134/0/501/365", "489/134/0/501/372", "489/134/0/501/375", "489/134/0/501/378", "489/134/0/501/380", "489/134/0/501/382", "489/134/0/501/384", "489/134/0/501/386", "489/134/0/501/388", "489/134/0/501/389", "489/134/0/501/390", "489/134/0/501/391", "489/134/0/501/393", "489/134/0/501/394", "489/134/0/501/395", "489/134/0/501/396", "489/134/0/501/397", "489/134/0/501/398", "489/134/0/501/399", "489/134/0/501/400", "489/134/0/501/401", "489/134/0/501/403", "489/134/0/501/405", "489/134/0/501/406", "489/134/0/501/407", "489/134/0/501/409", "489/134/0/501/410", "489/134/0/501/411", "489/134/0/501/412", "489/134/0/501/414", "489/134/0/501/416", "489/134/0/501/418", "489/134/0/501/420"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"514/138/57/466/271/470", ⟨2015, 7, 7, by decide +kernel⟩, ⟨["489/134/0/501/421", "489/134/0/501/422", "489/134/0/501/424", "489/134/0/501/425", "489/134/0/501/426", "489/134/0/501/427", "489/134/0/501/428", "489/134/0/501/429", "489/134/0/501/431", "489/134/0/501/434", "489/134/0/501/435", "489/134/0/501/436", "489/134/0/501/437", "489/134/0/501/438", "489/134/0/501/439", "489/134/0/501/440", "489/134/0/501/441", "489/134/0/501/443", "489/134/0/501/445", "489/134/0/501/448", "489/134/0/501/449", "489/134/0/501/450", "489/134/0/501/452", "489/134/0/501/453", "489/134/0/501/454", "489/134/0/501/455", "489/134/0/501/457", "489/134/0/501/458", "489/134/0/501/460", "489/134/0/501/2", "489/134/0/501/4", "489/134/0/501/5", "489/134/0/501/6", "489/134/0/501/7", "489/134/0/501/8", "489/134/0/501/9", "489/134/0/501/11", "489/134/0/501/14", "489/134/0/501/18"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/396"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/397"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/397"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/398"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/398"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/399"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/399"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/400"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/400"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/401"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/401"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/403"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/403"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/405"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/405"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/406"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/406"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/407"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/407"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/409"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/409"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/410"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/410"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/411"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/411"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/412"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/412"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/414"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/414"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/416"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/416"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/418"), (some "514/138/57/466/271/468"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "489/134/0/501/418"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/420"), none, (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/0/501/420"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/421"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/421"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/422"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/422"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/424"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/424"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/425"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/425"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/426"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/426"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/427"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/427"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/428"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/428"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/429"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/429"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/431"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/431"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/434"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/434"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/435"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/435"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/436"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/436"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/437"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/437"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/438"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/438"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/439"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/439"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/440"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/440"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/441"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/441"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/443"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/443"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/445"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/445"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/448"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/448"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/449"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/449"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/450"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/450"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/452"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/452"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/453"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/453"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/454"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/0/501/454"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/455"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/455"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/457"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/457"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/458"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/458"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/460"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/460"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/2"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1),
  (⟨(some "489/134/0/501/2"), (some "489/134/0/501/76/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/0/501/4"), (some "514/138/57/466/271/470"), (some ⟨2015, 7, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2015, 7, 7, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
