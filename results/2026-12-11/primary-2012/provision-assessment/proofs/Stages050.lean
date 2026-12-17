import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/143/335/396/321/0/393", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/362/0"], []⟩, none, .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/335/396/138/278", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/427/380/422/138", "434/142/123/427/380/422/278/138/398", "434/142/123/427/380/422/278/278/398", "434/142/123/427/380/422/321", "434/142/123/427/380/422/337", "434/142/123/427/380/422/354", "434/142/123/427/380/422/367", "434/142/123/427/380/422/1", "434/142/123/427/380/422/13", "434/142/123/427/380/422/28", "434/142/123/427/380/422/44", "434/142/123/427/380/422/56/0", "434/142/123/427/380/422/56/138/398", "434/142/123/427/380/422/56/278/398", "434/142/123/427/380/422/70", "434/142/123/427/380/422/83"], []⟩, none, .whole⟩,
  ⟨"435/143/335/396/138/278", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/428/362/301", "434/142/123/427/380/422/96"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"435/143/335/396/321/0/398", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/362/301", "434/142/123/427/380"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"435/144/232/396/278/393", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/365", "434/142/123/427/13"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/144/232/396/278/398", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/366"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/144/232/396/278/400", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/368"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/144/232/396/278/403", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/369"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/144/232/396/138", ⟨2014, 3, 11, by decide +kernel⟩, ⟨["434/142/123/428/370", "434/142/123/427/28"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/143/335/396/138/301/393", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/428/2"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/143/335/396/321/138", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["434/142/123/428/4"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/143/335/396/138/301/398", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/428/6"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/143/335/396/138/301/400", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/123/428/7"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/331"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/332"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/333"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/336"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/338"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/339"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/341"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/342"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/344"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/345"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/347"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/349"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/351"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/353"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/355"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/356"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/357"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/358"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/359"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/361"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/362/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/362/0"), (some "435/143/335/396/321/0/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/428/362/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/362/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/362/301"), (some "435/143/335/396/138/278"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/123/428/362/301"), (some "435/143/335/396/321/0/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/123/428/362/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/363"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/428/365"), (some "435/144/232/396/278/393"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/366"), (some "435/144/232/396/278/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/368"), (some "435/144/232/396/278/400"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/369"), (some "435/144/232/396/278/403"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/370"), (some "435/144/232/396/138"), (some ⟨2014, 3, 11, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2014, 3, 11, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/2"), (some "435/143/335/396/138/301/393"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/4"), (some "435/143/335/396/321/138"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/428/6"), (some "435/143/335/396/138/301/398"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/428/7"), (some "435/143/335/396/138/301/400"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2013, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "434/142/123/427/0/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/0/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/0/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/0/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/0/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/0/422/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/138/422/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/354"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/367"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/380"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/1"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/13"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/28"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/44"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/56"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/70"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/83"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/96"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/138/422/108"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/123"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/139"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/164"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/177"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/189"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/201"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/214"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/229"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/241"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/253"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/264"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/138/422/279"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/285"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/287"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/290"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/293"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/138/422/295"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/278/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/278/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/278/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/278/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/278/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/301/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/123/427/301/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/301/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/301/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/321/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/321/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/321/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/0"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/138"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/278"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/301"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/321"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/123/427/337/422/337"), none, (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
