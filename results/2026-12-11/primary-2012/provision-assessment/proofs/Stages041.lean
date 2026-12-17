import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/266/396/138/404", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/32", "434/142/1/428/33", "434/142/1/428/34", "434/142/1/428/36", "434/142/1/428/38", "434/142/1/428/39", "434/142/1/428/40", "434/142/1/423/278/402/321"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/142/266/396/138/405", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/42", "434/142/1/428/45", "434/142/1/428/46"], ["434/142/1/428/42"]⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/313/396/301/398", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/428/48"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/143/313/396/301/400", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/428/49", "434/142/1/428/50"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/143/313/396/301/403", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/428/51", "434/142/1/428/52", "434/142/1/428/53", "434/142/1/428/54"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := []
private def authorities6 : List StartAuthority := [⟨"435/142/204/396/138/404", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/57"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/204/396/138/405", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/58/354", "434/142/1/428/58/367", "434/142/1/428/58/380", "434/142/1/428/58/28"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/142/250/396/138/393", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/59"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/142/250/396/138/398", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/60"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/142/133/396/138", ⟨2012, 9, 1, by decide +kernel⟩, ⟨["434/142/1/428/62"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/142/250/396/138/403", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/66"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/142/250/396/138/404", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/67"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/143/17/396/138", ⟨2013, 5, 14, by decide +kernel⟩, ⟨["434/142/1/428/68"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"435/143/313/396/278/404", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/0"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"435/143/313/396/278/405", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/138"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"435/143/313/396/278/406", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/278"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"435/143/313/396/138/403", ⟨2013, 3, 4, by decide +kernel⟩, ⟨["434/142/1/427/301"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"435/143/313/396/278/407", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/321"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/33"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/34"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/36"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/38"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/39"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/40"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/45"), (some "435/142/266/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/46"), (some "435/142/266/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/48"), (some "435/143/313/396/301/398"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/49"), (some "435/143/313/396/301/400"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/50"), (some "435/143/313/396/301/400"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/51"), (some "435/143/313/396/301/403"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/52"), (some "435/143/313/396/301/403"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/53"), (some "435/143/313/396/301/403"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/54"), (some "435/143/313/396/301/403"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/55"), (some "435/144/307/396/138/393"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/57"), (some "435/142/204/396/138/404"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨none, (some "435/144/307/396/138/398"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities5, .targetUnresolved, [], 1),
  (⟨none, (some "435/142/204/396/138/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .targetUnresolved, [], 1),
  (⟨(some "434/142/1/428/59"), (some "435/142/250/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/60"), (some "435/142/250/396/138/398"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/62"), (some "435/142/133/396/138"), (some ⟨2012, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/64"), (some "435/142/250/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/66"), (some "435/142/250/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/67"), (some "435/142/250/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 12, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/68"), (some "435/143/17/396/138"), (some ⟨2013, 5, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨none, (some "435/143/313/396/278/404"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities14, .targetUnresolved, [], 95),
  (⟨(some "434/142/1/427/138/422/0"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/138"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/278"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/301"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/321"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/337"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/354"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/138/422/367"), (some "435/143/313/396/278/405"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/0"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 106 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/278/422/138"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/278"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/301"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/321"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/337"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/354"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/367"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/380"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/278/422/1"), (some "435/143/313/396/278/406"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/301/422/0"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/138"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/278"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/301/422/301"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/321"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/337"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/354"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/367"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/380"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/1"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/13"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/301/422/28"), (some "435/143/313/396/138/403"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/321/422/0"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/138"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/278"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/301"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/321"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/337"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/354"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/367"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/380"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/1"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/13"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/28"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/44"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/56"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/70"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/83"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/96"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/108"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/123"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/139"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/164"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/177"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/189"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/201"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/214"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/229"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/241"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/253"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/264"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/279"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/285"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/287"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/290"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/293"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/295"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/297"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/298"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/299"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/300"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
