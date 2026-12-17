import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"502/134/433/466/130/464", ⟨2011, 1, 19, by decide +kernel⟩, ⟨["467/134/0/501/0"], []⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"502/135/177/466/130", ⟨2012, 2, 13, by decide +kernel⟩, ⟨["467/134/0/501/299"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/0"), (some "502/134/433/466/130/464"), (some ⟨2011, 1, 19, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/130"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/271"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/271"), none, (some ⟨2013, 3, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/271"), none, (some ⟨2012, 9, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/271"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/374"), none, (some ⟨2013, 3, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/374"), none, (some ⟨2012, 9, 19, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/374/0"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/374/130"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 2),
  (⟨(some "467/134/0/501/392"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/404"), none, (some ⟨2013, 3, 31, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/419"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/433"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/447"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/1"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/17"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/30"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/43"), none, (some ⟨2011, 4, 18, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/54"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/69"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/81"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/95"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/106"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/117"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/131"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/153"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/164"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/177"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/189"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/202"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/217"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/230"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/242"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/256"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/272"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/287"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/299"), (some "502/135/177/466/130"), (some ⟨2012, 2, 13, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 2, 13, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/310"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/321"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/332"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/343"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/354"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/365"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/372"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/375"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/378"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/380"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/382"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/384"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/386"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/388"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/389"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/390"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/391"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/393"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/394"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/395"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/396"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/397"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/398"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/399"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/400"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/401"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/403"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/405"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/406"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/407"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/409"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/410"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/411"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/412"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/414"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/416"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/418"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/420"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/421"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/422"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/424"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/425"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/426"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/427"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/428"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/429"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/431"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/434"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/435"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/436"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/437"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/438"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/439"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/440"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/441"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/443"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/445"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/448"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
