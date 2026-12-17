import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/134/377/466/130", ⟨2011, 12, 14, by decide +kernel⟩, ⟨["491/134/242/501/0", "491/134/242/501/130"], []⟩, (some [.northernIreland]), .qualified⟩,
  ⟨"492/134/377/466/130", ⟨2011, 12, 14, by decide +kernel⟩, ⟨["491/134/242/501/271", "491/134/242/501/374/130", "491/134/242/501/374/271"], []⟩, (some [.northernIreland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/343"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/354"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/365"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/372"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/375"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/378"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/380"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/382"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/384"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/386"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/388"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/389"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/390"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/391"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/393"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/394"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/395"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/396"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/397"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/398"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/399"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/400"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/401"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/403"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/405"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/406"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/407"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/409"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/410"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/411"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/412"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/414"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/416"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/418"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/420"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/421"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/422"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/424"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/425"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/426"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/427"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/428"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/429"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/431"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/434"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/435"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/436"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/437"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/438"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/439"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/440"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/441"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/443"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/445"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/448"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/449"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/450"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/452"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/453"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/454"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/455"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/457"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/458"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/460"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/2"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/4"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/5"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/6"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/7"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/8"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/9"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/11"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/202/500/404/495/12"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/14"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/18"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/404/495/19"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/500/419"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/39"), none, (some ⟨2015, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/202/501/39"), none, (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/242/501/0"), (some "492/134/377/466/130"), (some ⟨2011, 12, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/242/501/130"), (some "492/134/377/466/130"), (some ⟨2011, 12, 14, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/242/501/271"), (some "492/134/377/466/130"), (some ⟨2011, 12, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "491/134/242/501/374/130"), (some "492/134/377/466/130"), (some ⟨2011, 12, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 12, 14, by decide +kernel⟩], 1),
  (⟨(some "491/134/242/501/374/271"), (some "492/134/377/466/130"), (some ⟨2011, 12, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2011, 12, 14, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "506/134/0/501/0"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/130"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/374"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/392"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/404"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/419"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/433"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/447"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/1"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/17"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/30"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "506/134/0/501/43"), (some "505/134/130/466/130"), (some ⟨2011, 9, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
