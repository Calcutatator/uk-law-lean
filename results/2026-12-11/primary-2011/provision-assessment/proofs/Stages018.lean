import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"514/135/28/466/130/0/479", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/412", "489/134/374/501/414", "489/134/374/501/416", "489/134/374/501/418", "489/134/374/501/420", "489/134/374/501/421", "489/134/374/501/422", "489/134/374/501/424", "489/134/374/501/425", "489/134/374/501/426"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"489/134/374/501/104/130/468", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/501/398", "489/134/374/501/427"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"489/134/374/501/104/0/464", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/501/401", "489/134/374/501/428", "489/134/374/501/431", "489/134/374/501/434", "489/134/374/501/80"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"514/135/28/466/130/0/480", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/429"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"514/135/28/466/130/0/485", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/435", "489/134/374/501/436", "489/134/374/501/437", "489/134/374/501/438", "489/134/374/501/439", "489/134/374/501/440", "489/134/374/501/441"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"514/135/28/466/130/0/486", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/443", "489/134/374/501/445", "489/134/374/501/448", "489/134/374/501/449", "489/134/374/501/450", "489/134/374/501/452", "489/134/374/501/453", "489/134/374/501/454", "489/134/374/501/455", "489/134/374/501/457", "489/134/374/501/458", "489/134/374/501/460"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"489/134/374/501/104/130/470", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/496/419/472/130", "489/134/374/501/2", "489/134/374/501/4", "489/134/374/501/5", "489/134/374/501/6", "489/134/374/501/7", "489/134/374/501/8", "489/134/374/501/9", "489/134/374/501/11", "489/134/374/501/12", "489/134/374/501/14", "489/134/374/501/18", "489/134/374/501/19", "489/134/374/501/20", "489/134/374/501/22", "489/134/374/501/23", "489/134/374/501/24", "489/134/374/496/419/472/271", "489/134/374/501/25", "489/134/374/501/26", "489/134/374/496/419/472/374", "489/134/374/501/27", "489/134/374/501/29", "489/134/374/501/31", "489/134/374/501/32", "489/134/374/496/419/472/392", "489/134/374/501/34", "489/134/374/501/35", "489/134/374/501/37", "489/134/374/501/38", "489/134/374/496/419/472/404", "489/134/374/501/39", "489/134/374/501/40", "489/134/374/501/41", "489/134/374/496/419/472/419", "489/134/374/501/42", "489/134/374/496/419/472/433", "489/134/374/501/44", "489/134/374/501/45", "489/134/374/501/46", "489/134/374/501/47", "489/134/374/496/419/472/447", "489/134/374/501/48", "489/134/374/501/49", "489/134/374/501/50", "489/134/374/501/51", "489/134/374/501/52", "489/134/374/501/53", "489/134/374/501/55"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/420"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/421"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/421"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/422"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/422"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/424"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/424"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/425"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/425"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/426"), (some "514/135/28/466/130/0/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/426"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/427"), (some "489/134/374/501/104/130/468"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/428"), (some "489/134/374/501/104/0/464"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/429"), (some "514/135/28/466/130/0/480"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/429"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/431"), (some "489/134/374/501/104/0/464"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/434"), (some "489/134/374/501/104/0/464"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/435"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/435"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/436"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/436"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/437"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/437"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/438"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/438"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/439"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/439"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/440"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/440"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/441"), (some "514/135/28/466/130/0/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/441"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/443"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/443"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/445"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/445"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/448"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/448"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/449"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/449"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/450"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/450"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/452"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/452"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/453"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/453"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/454"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/454"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/455"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/455"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/457"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/457"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/458"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/458"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/460"), (some "514/135/28/466/130/0/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/460"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .whole⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/2"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/4"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/5"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/6"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/7"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/8"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/9"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/11"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/12"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/14"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/18"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/19"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/20"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/22"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/23"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/24"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/25"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/26"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/27"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/29"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/31"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/32"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/34"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/35"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/37"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/38"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/39"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/40"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/41"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/42"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/44"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/45"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/46"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/47"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/48"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/49"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/50"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/51"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/52"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/53"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/55"), (some "489/134/374/501/104/130/470"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
