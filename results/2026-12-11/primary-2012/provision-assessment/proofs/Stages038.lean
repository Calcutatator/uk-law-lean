import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/161/396/278/405", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/301"], []⟩, none, .qualified⟩,
  ⟨"435/142/161/396/278/405", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/301"], []⟩, (some [.england]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/142/30/396/301/406", ⟨2012, 7, 10, by decide +kernel⟩, ⟨["434/142/380/427/321"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/30/396/301/407", ⟨2012, 7, 10, by decide +kernel⟩, ⟨["434/142/380/427/337"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"435/142/161/396/138/398", ⟨2012, 8, 10, by decide +kernel⟩, ⟨["434/142/380/427/354/422/278/138", "434/142/380/427/354/422/56/301"], []⟩, none, .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/219/396/138/403", ⟨2012, 10, 15, by decide +kernel⟩, ⟨["434/142/380/427/367/422/0", "434/142/380/427/367/422/138", "434/142/380/427/367/422/278", "434/142/380/427/367/422/301", "434/142/380/427/367/422/321", "434/142/380/427/367/422/337", "434/142/380/427/367/422/354", "434/142/380/427/367/422/367", "434/142/380/427/367/422/380", "434/142/380/427/367/422/1", "434/142/380/427/367/422/13", "434/142/380/427/367/422/44", "434/142/380/427/367/422/56", "434/142/380/427/367/422/70", "434/142/380/427/367/422/83", "434/142/380/427/367/422/96", "434/142/380/427/367/422/108", "434/142/380/427/367/422/123", "434/142/380/427/367/422/139"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/143/166/396/278/400", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/380/423/0", "434/142/380/427/380/422/0", "434/142/380/427/380/422/138", "434/142/380/427/380/422/278", "434/142/380/427/380/422/301"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/143/26/396/138/404/408", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/380/422/11"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/143/26/396/138/404/409", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/380/422/12", "434/142/380/427/380/422/14", "434/142/380/427/380/422/15"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"435/143/26/396/138/404/410", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/380/422/18"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/143/26/396/138/404/411", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/380/422/25"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"435/143/26/396/138/404/436", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/380/422/27", "434/142/380/427/380/422/29", "434/142/380/427/380/422/31", "434/142/380/427/380/422/32", "434/142/380/427/380/422/33", "434/142/380/427/380/422/34", "434/142/380/427/380/422/36", "434/142/380/427/380/422/38", "434/142/380/427/380/422/39", "434/142/380/427/380/422/40"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/143/316/396/138/403", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/380/427/380/422/52", "434/142/380/427/380/422/53", "434/142/380/427/380/422/54", "434/142/380/427/380/422/55", "434/142/380/427/380/422/57", "434/142/380/427/380/422/58", "434/142/380/427/380/422/59"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/142/219/396/138/404", ⟨2012, 10, 15, by decide +kernel⟩, ⟨["434/142/380/427/380/423/367", "434/142/380/427/380/422/45", "434/142/380/427/380/422/46", "434/142/380/427/380/422/48", "434/142/380/427/380/422/49"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/301/422/96"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/321"), (some "435/142/30/396/301/406"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/337/422/0"), (some "435/142/30/396/301/407"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/337/422/138"), (some "435/142/30/396/301/407"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/337/422/278"), (some "435/142/30/396/301/407"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/354/422/0"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/138"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/278"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/301"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/321"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/337"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/354"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/354/422/367"), (some "435/142/182/396/138/448/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/380/301"), (some "435/142/182/396/138/448/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/380/321"), (some "435/142/182/396/138/448/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/380/337"), (some "435/142/182/396/138/448/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/28/0"), (some "435/142/182/396/138/448/410"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/28/138"), (some "435/142/182/396/138/448/411"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/28/278"), (some "435/142/182/396/138/448/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/28/301"), (some "435/142/182/396/138/448/436"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/142/182/396/138/448/437"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "434/142/380/427/354/422/56"), (some "435/142/182/396/138/448/438"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/354/422/278/138"), (some "435/142/161/396/138/398"), (some ⟨2012, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/354/422/56/301"), (some "435/142/161/396/138/398"), (some ⟨2012, 8, 10, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/367/422/0"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/138"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/278"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/301"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/321"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/337"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/354"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/367"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/380"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/1"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/13"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/44"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/367/422/56"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/70"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/83"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/96"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/108"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/123"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/139"), (some "435/142/219/396/138/403"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/367/422/28"), (some "435/142/219/396/278/398"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/0"), (some "435/143/166/396/278/400"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/138"), (some "435/143/166/396/278/400"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/278"), (some "435/143/166/396/278/400"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/301"), (some "435/143/166/396/278/400"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/11"), (some "435/143/26/396/138/404/408"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨none, (some "435/143/26/396/138/404/409"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .targetUnresolved, [], 2),
  (⟨(some "434/142/380/427/380/422/15/301"), (some "435/143/26/396/138/404/409"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/18"), (some "435/143/26/396/138/404/410"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/25"), (some "435/143/26/396/138/404/411"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities10, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/380/427/380/422/27/393"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/27/398"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/29"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/31"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/32"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/33"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/34"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/36"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/38"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/39"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/40"), (some "435/143/26/396/138/404/436"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/380/422/52"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/53"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/54"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/55"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/57"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/58"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/59"), (some "435/143/316/396/138/403"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/45"), (some "435/142/219/396/138/404"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/46"), (some "435/142/219/396/138/404"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/48"), (some "435/142/219/396/138/404"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/49"), (some "435/142/219/396/138/404"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/295"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/297"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/298"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/299"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/300"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/302"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/305"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/306"), (some "435/142/182/396/138/394/408"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/308"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/309"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/311"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/314"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/315"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/319"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/320"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/322"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/324"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/326"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/327"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/328"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/380/422/329"), (some "435/142/182/396/138/394/409"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
