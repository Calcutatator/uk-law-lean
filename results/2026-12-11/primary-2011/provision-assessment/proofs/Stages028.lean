import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"492/135/74/466/130/468", ⟨2012, 4, 2, by decide +kernel⟩, ⟨["491/134/81/501/400/130", "491/134/81/500/392"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"492/135/370/466/130/468", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["491/134/81/500/0"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"492/135/315/466/130/464", ⟨2012, 9, 17, by decide +kernel⟩, ⟨["491/134/95/501/95"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"492/135/315/466/130/468", ⟨2012, 9, 17, by decide +kernel⟩, ⟨["491/134/95/501/202", "491/134/95/501/217", "491/134/95/501/230"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"492/135/315/466/130/470", ⟨2012, 9, 17, by decide +kernel⟩, ⟨["491/134/95/501/242", "491/134/95/501/256", "491/134/95/501/272", "491/134/95/501/287", "491/134/95/501/299", "491/134/95/501/310"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"492/144/445/466/130", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["491/134/106/501/30"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"492/135/447/466/130", ⟨2012, 3, 1, by decide +kernel⟩, ⟨["491/134/106/501/43", "491/134/106/501/54"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/501/386"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/388"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/389"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/390"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/391"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/393"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/394"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/395"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/396"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/397"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/398"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/501/400"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/501/400/130"), (some "492/135/74/466/130/468"), (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "491/134/81/501/401"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/0/495/0"), (some "492/135/370/466/130/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/81/500/0/495/130"), (some "492/135/370/466/130/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/81/500/0/495/271"), (some "492/135/370/466/130/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/81/500/0/495/374"), (some "492/135/370/466/130/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/81/500/0/495/392"), (some "492/135/370/466/130/468"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/81/500/130/495/0"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/130"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/271"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/374"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/392"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/500/130/495/404"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/419"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/433"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/447"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/1"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/17"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/30"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/43"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/54"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/69"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/81"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/95"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/500/130/495/106"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/130/495/117"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/0"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/130"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/271"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/374"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/392"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/404"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/419"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/433"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/447"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/1"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/500/271/495/17"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/30"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/43"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/54"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/69"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/81"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/271/495/95"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/374/495/0"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/374/495/130"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/374/495/271"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/374/495/374"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/374/495/392"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/81/500/374/495/404"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/392"), none, (some ⟨2012, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/81/500/392"), none, (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/95/501/95"), (some "492/135/315/466/130/464"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/202"), (some "492/135/315/466/130/468"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/217"), (some "492/135/315/466/130/468"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/230"), (some "492/135/315/466/130/468"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/242"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/256"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/272"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/287"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "491/134/95/501/299"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/95/501/310"), (some "492/135/315/466/130/470"), (some ⟨2012, 9, 17, by decide +kernel⟩), none, .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "491/134/106/501/30"), (some "492/144/445/466/130"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/106/501/130"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/271"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/374"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/404"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/419"), none, (some ⟨2012, 12, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/433"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/447"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/1"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/43"), (some "492/135/447/466/130"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "491/134/106/501/54"), (some "492/135/447/466/130"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 3, 1, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "491/134/106/501/69"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/501/95"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/0"), none, (some ⟨2012, 12, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/0"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/0"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/130"), none, (some ⟨2012, 12, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/130"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/130"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/0"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/130"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "491/134/106/500/271/495/271"), none, (some ⟨2012, 5, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
