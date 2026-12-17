import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/135/319/466/130/0", ⟨2012, 9, 14, by decide +kernel⟩, ⟨["491/134/419/501/0", "491/134/419/501/130", "491/134/419/501/271", "491/134/419/501/374", "491/134/419/501/392", "491/134/419/501/404", "491/134/419/501/419", "491/134/419/501/433", "491/134/419/501/447", "491/134/419/501/1", "491/134/419/501/17", "491/134/419/501/30", "491/134/419/501/43", "491/134/419/501/54"], ["491/134/419/501/271/392", "491/134/419/501/419/0/468"]⟩, (some [.northernIreland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"492/135/45/466/130", ⟨2012, 4, 9, by decide +kernel⟩, ⟨["491/134/447/501/130"], []⟩, (some [.northernIreland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/392/501/130"), (some "492/136/321/466/130/130"), (some ⟨2013, 3, 12, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/0"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/130"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/271"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/374"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/392"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/404"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/419"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/433"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/447"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/1"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/17"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/404/501/30"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/43"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/54"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/69"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/81"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/95"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/106"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/117"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/131"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/153"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/164"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/177"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/404/501/189"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/202"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/217"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/230"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/242"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/256"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/272"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/310"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/321"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/501/332"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/0"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/130"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/404/500/495/271"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/374"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/392"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/404"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/419"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/433"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/447"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/1"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/17"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/30"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/404/500/495/43"), (some "492/134/454/466/130"), (some ⟨2011, 3, 21, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/419/501/130"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/419/501/271/0"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/130"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/271"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/374"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/404"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/419"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/433"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/447"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/271/1"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/374"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/392"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/404"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/419/501/419/0/464"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/0/470"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/130"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/271"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/374"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/392"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/404"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/419"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/419/433"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/433"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/447"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/1"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/419/501/17"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/30"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/43"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/54"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/419/501/0"), (some "492/135/319/466/130/0"), (some ⟨2012, 9, 14, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "491/134/447/501/130"), (some "492/135/45/466/130"), (some ⟨2012, 4, 9, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 4, 9, by decide +kernel⟩], 1),
  (⟨(some "491/134/447/501/374"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/433"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/17"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/30"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/43"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/54"), none, (some ⟨2011, 10, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/447/501/0"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/271"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/392"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/404"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/419"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/447"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/1"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/69"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/81"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/501/95"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/0"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/447/500/0/495/130"), none, (some ⟨2011, 7, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
