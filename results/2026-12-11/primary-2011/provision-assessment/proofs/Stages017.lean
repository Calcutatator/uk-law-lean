import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"514/135/28/466/130/0/468", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/433", "489/134/374/501/447", "489/134/374/501/1", "489/134/374/501/17", "489/134/374/501/30", "489/134/374/501/43", "489/134/374/501/54", "489/134/374/501/69", "489/134/374/501/81", "489/134/374/501/95", "489/134/374/501/106", "489/134/374/501/117", "489/134/374/501/131", "489/134/374/501/153", "489/134/374/501/164"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"514/135/28/466/130/0/470", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/177", "489/134/374/501/189", "489/134/374/501/202", "489/134/374/501/217", "489/134/374/501/230", "489/134/374/501/242", "489/134/374/501/256", "489/134/374/501/272", "489/134/374/501/287", "489/134/374/501/299", "489/134/374/501/310"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"489/134/374/501/104/130/464", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/496/271", "489/134/374/501/321", "489/134/374/501/332", "489/134/374/501/343", "489/134/374/496/374", "489/134/374/501/354", "489/134/374/501/365", "489/134/374/501/372", "489/134/374/501/375", "489/134/374/501/378", "489/134/374/501/380", "489/134/374/501/382", "489/134/374/501/384", "489/134/374/501/386", "489/134/374/501/388", "489/134/374/501/389", "489/134/374/501/390", "489/134/374/501/391", "489/134/374/501/393", "489/134/374/501/394", "489/134/374/501/395", "489/134/374/501/396", "489/134/374/501/397"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"489/134/374/501/104/130/468", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/501/398", "489/134/374/501/427"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"514/135/28/466/130/0/473", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/399", "489/134/374/501/400"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"489/134/374/501/104/0/464", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/501/401", "489/134/374/501/428", "489/134/374/501/431", "489/134/374/501/434", "489/134/374/501/80"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"514/135/28/466/130/0/475", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/406"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"514/135/28/466/130/0/477", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/407"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/135/28/466/130/0/478", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/409", "489/134/374/501/410", "489/134/374/501/411"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/135/28/466/130/0/479", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/412", "489/134/374/501/414", "489/134/374/501/416", "489/134/374/501/418", "489/134/374/501/420", "489/134/374/501/421", "489/134/374/501/422", "489/134/374/501/424", "489/134/374/501/425", "489/134/374/501/426"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/1"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/1"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/17"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/17"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/30"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/30"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/43"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/43"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/54"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/54"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/69"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/69"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/81"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/81"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/95"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/95"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/106"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/106"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/117"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/117"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/131"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/131"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/153"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/153"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/164"), (some "514/135/28/466/130/0/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/164"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/177"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/177"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/189"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/189"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/202"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/202"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/217"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/217"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/230"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/230"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/242"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/242"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/256"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/256"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/272"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/272"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/287"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/287"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/299"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/299"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/310"), (some "514/135/28/466/130/0/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/310"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/321"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/332"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/343"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/354"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/365"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/372"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/375"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/378"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/380"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/382"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/384"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/386"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/388"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/389"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/390"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/391"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/393"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/394"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/395"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/396"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/397"), (some "489/134/374/501/104/130/464"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/398"), (some "489/134/374/501/104/130/468"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/399"), (some "514/135/28/466/130/0/473"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/399"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/400"), (some "514/135/28/466/130/0/473"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/400"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/401"), (some "489/134/374/501/104/0/464"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/403"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/405"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/406"), (some "514/135/28/466/130/0/475"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/406"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/407"), (some "514/135/28/466/130/0/477"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/407"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/409"), (some "514/135/28/466/130/0/478"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/409"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/410"), (some "514/135/28/466/130/0/478"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/410"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/411"), (some "514/135/28/466/130/0/478"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/411"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/412"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/412"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/414"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/414"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/416"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/416"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/418"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/418"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/420"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
