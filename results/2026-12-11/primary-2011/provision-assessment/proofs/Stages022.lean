import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"489/134/404/501/81/0", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["489/134/404/501/0"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"489/134/404/501/81/130", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/404"], ["489/134/404/501/0"]⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/382"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/384"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/386"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/388"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/389"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/390"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/391"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/393"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/394"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/395"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/395"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/396"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/397"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/398"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/399"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/400"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/400"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/401"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/403"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/405"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/406"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/407"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/409"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/410"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/410"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/411"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/412"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/414"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/416"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/418"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/420"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/421"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/422"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/422"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/424"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/425"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/426"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/427"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/427"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/428"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/429"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/431"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/434"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/435"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/436"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/437"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/438"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/439"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/501/440"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/441"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/443"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/501/443"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/0"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/130"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/271"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/374"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/392"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/404"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/419"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/433"), none, (some ⟨2011, 12, 2, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/392/500/495/447"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/1"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/17"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/30"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/43"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/54"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/69"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/81"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/95"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/106"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/117"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "489/134/392/500/495/131"), none, (some ⟨2011, 10, 18, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/404/501/0"), (some "489/134/404/501/81/0"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2014, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/130"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/271"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/374"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/392"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/404"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/419"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/433"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/447"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/1"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/17"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/30"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/404/501/43"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/54"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/69"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/81"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/501/95"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/404/500"), (some "489/134/404/501/81/130"), (some ⟨2011, 7, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2011, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "489/134/419/501/0"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/130"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/271"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/374"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/392"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "489/134/419/501/404"), (some "489/134/419/501/310/130"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
