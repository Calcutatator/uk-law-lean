import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/143/335/396/138/278", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/427/380/422/138", "434/142/123/427/380/422/278/138/398", "434/142/123/427/380/422/278/278/398", "434/142/123/427/380/422/321", "434/142/123/427/380/422/337", "434/142/123/427/380/422/354", "434/142/123/427/380/422/367", "434/142/123/427/380/422/1", "434/142/123/427/380/422/13", "434/142/123/427/380/422/28", "434/142/123/427/380/422/44", "434/142/123/427/380/422/56/0", "434/142/123/427/380/422/56/138/398", "434/142/123/427/380/422/56/278/398", "434/142/123/427/380/422/70", "434/142/123/427/380/422/83"], []⟩, none, .whole⟩,
  ⟨"435/143/335/396/138/278", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/428/362/301", "434/142/123/427/380/422/96"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/335/396/321/0/398", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/362/301", "434/142/123/427/380"], []⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"435/144/232/396/278/393", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/365", "434/142/123/427/13"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/144/232/396/138", ⟨2014, 3, 11, by decide +kernel⟩, ⟨["434/142/123/428/370", "434/142/123/427/28"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"429/144/293/396/138", ⟨2014, 3, 3, by decide +kernel⟩, ⟨["434/142/139/428/0", "434/142/139/428/138", "434/142/139/428/278", "434/142/139/428/301"], []⟩, (some [.scotland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/143/210/396/278", ⟨2013, 10, 21, by decide +kernel⟩, ⟨["434/142/139/428/0", "434/142/139/428/138", "434/142/139/428/278", "434/142/139/428/301"], []⟩, (some [.england, .wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/337/422/354"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/367"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/354"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/354"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/367"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/380"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/367/422/1"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/367/422/13"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/380/422/138"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨none, (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .targetUnresolved, [], 2),
  (⟨(some "434/142/123/427/380/422/321"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/337"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/354"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/367"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/1"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/13"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/28"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/44"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/380/422/70"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/83"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/380/422/96"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/380/422/0"), (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨none, (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .targetUnresolved, [], 2),
  (⟨(some "434/142/123/427/380/422/301"), (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/123/427/380/422/380"), (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/123/427/380/422/96"), (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/123/427/1/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/1/422/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/367"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/380"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/1"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/13"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/28"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/44"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/56"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/70"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/83"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/96"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/1/422/108"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/13/422/0"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/138"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/278"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/301"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/321"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/337"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/354"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/367"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/380"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/1"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/13"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/28"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/13/422/44"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/56"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/70"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/83"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/96"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/13/422/108"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/0"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/138"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/278"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/301"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/321"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/337"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/28/422/354"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/427/28/422/367"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/0"), (some "429/144/293/396/138"), (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/0"), (some "435/143/210/396/278"), (some ⟨2013, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/138"), (some "429/144/293/396/138"), (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/138"), (some "435/143/210/396/278"), (some ⟨2013, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/278"), (some "429/144/293/396/138"), (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/278"), (some "435/143/210/396/278"), (some ⟨2013, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/301"), (some "429/144/293/396/138"), (some ⟨2014, 3, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/139/428/301"), (some "435/143/210/396/278"), (some ⟨2013, 10, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "434/142/164/428/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/0"), none, (some ⟨2013, 2, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/164/428/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/301"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/164/428/301"), none, (some ⟨2013, 2, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/301/0"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/301/138"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/301/278"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/301/301"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/321"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/321"), none, (some ⟨2013, 2, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/337"), none, (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/164/428/337"), none, (some ⟨2013, 1, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/164/428/337"), none, (some ⟨2013, 2, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel
