import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/204/396/138/400", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/339"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/142/204/396/138/403", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/341"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/266/396/138/393", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/342", "434/142/1/428/344", "434/142/1/428/345", "434/142/1/428/347", "434/142/1/428/349", "434/142/1/428/351", "434/142/1/428/353", "434/142/1/428/355", "434/142/1/428/356", "434/142/1/428/357", "434/142/1/428/358", "434/142/1/428/359", "434/142/1/428/361", "434/142/1/428/362", "434/142/1/428/363", "434/142/1/428/365", "434/142/1/428/366", "434/142/1/428/368", "434/142/1/428/369", "434/142/1/428/370", "434/142/1/428/371", "434/142/1/428/372", "434/142/1/428/373", "434/142/1/428/375", "434/142/1/428/377", "434/142/1/428/378", "434/142/1/428/379"], ["434/142/1/428/349/138/393", "434/142/1/428/349/321/393", "434/142/1/428/362", "434/142/1/428/363", "434/142/1/428/365/278", "434/142/1/428/373", "434/142/1/428/375", "434/142/1/428/377", "434/142/1/428/378"]⟩, none, .whole⟩,
  ⟨"435/142/266/396/138/393", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/365/278"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/99/396/138/393", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/301"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/99/396/138/398", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/321"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/99/396/278", ⟨2012, 10, 15, by decide +kernel⟩, ⟨["434/142/13/428/337"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/99/396/138/400", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/354"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := []
private def authorities8 : List StartAuthority := [⟨"435/142/99/396/138/403", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/380"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/142/99/396/138/404", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/1"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/142/99/396/138/405", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/28"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/142/99/396/138/406", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/56"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/142/99/396/138/407", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/70"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/142/99/396/138/408", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/83"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"435/142/217/396/278", ⟨2013, 8, 1, by decide +kernel⟩, ⟨["434/142/13/428/108"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"435/142/99/396/138/413", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/139"], []⟩, none, .whole⟩]
private def authorities16 : List StartAuthority := [⟨"435/142/99/396/138/414", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/164"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"435/142/99/396/138/415", ⟨2012, 7, 3, by decide +kernel⟩, ⟨["434/142/13/428/177"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"435/144/289/396/138", ⟨2014, 12, 12, by decide +kernel⟩, ⟨["434/142/13/428/287"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"435/143/337/396/138/393", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["434/142/13/428/293"], []⟩, none, .whole⟩]
private def authorities20 : List StartAuthority := [⟨"435/143/337/396/138/398", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["434/142/13/428/295"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"435/143/337/396/138/400", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["434/142/13/428/297"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"435/143/337/396/138/403", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["434/142/13/428/298"], []⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"435/143/337/396/138/404", ⟨2013, 4, 22, by decide +kernel⟩, ⟨["434/142/13/428/299"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"435/145/352/396/138/393", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["434/142/13/428/0"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"435/145/352/396/138/398", ⟨2015, 7, 1, by decide +kernel⟩, ⟨["434/142/13/428/278"], []⟩, none, .whole⟩]
private def authorities26 : List StartAuthority := [⟨"435/142/122/396/138/393", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/354/422/354/138"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"435/142/122/396/138/398", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/354/422/13"], []⟩, none, .whole⟩]
private def authorities28 : List StartAuthority := [⟨"435/142/122/396/138/400", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/354/422/28"], []⟩, none, .whole⟩]
private def authorities29 : List StartAuthority := [⟨"435/142/122/396/138/403", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/354/422/264"], []⟩, none, .whole⟩]
private def authorities30 : List StartAuthority := [⟨"435/142/125/396/138/393", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/367/422/337/138"], []⟩, none, .whole⟩]
private def authorities31 : List StartAuthority := [⟨"435/142/125/396/138/398", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/367/422/367"], []⟩, none, .whole⟩]
private def authorities32 : List StartAuthority := [⟨"435/142/125/396/138/400", ⟨2012, 7, 19, by decide +kernel⟩, ⟨["434/142/56/427/367/422/380"], []⟩, none, .whole⟩]
private def authorities33 : List StartAuthority := [⟨"434/142/56/427/229/422/354/138", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/56/427/229/422/301", "434/142/56/427/229/422/337"], []⟩, none, .whole⟩]
private def authorities34 : List StartAuthority := [⟨"435/143/252/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/56/427/299"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/339"), (some "435/142/204/396/138/400"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/341"), (some "435/142/204/396/138/403"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/342"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/344"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/345"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/347"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/351"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/353"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/355"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/356"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/357"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/358"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/359"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/361"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/13/428/301"), (some "435/142/99/396/138/393"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/321"), (some "435/142/99/396/138/398"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/337"), (some "435/142/99/396/278"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/354"), (some "435/142/99/396/138/400"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/367"), (some "435/142/217/396/138/393"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/428/380"), (some "435/142/99/396/138/403"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/1"), (some "435/142/99/396/138/404"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/28"), (some "435/142/99/396/138/405"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/44"), (some "435/142/217/396/138/398"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/428/56"), (some "435/142/99/396/138/406"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/13/428/70"), (some "435/142/99/396/138/407"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/83"), (some "435/142/99/396/138/408"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/96"), (some "435/142/217/396/138/400"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/428/108"), (some "435/142/217/396/278"), (some ⟨2013, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2013, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/123"), (some "435/142/217/396/138/403"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/428/139"), (some "435/142/99/396/138/413"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/164"), (some "435/142/99/396/138/414"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/177"), (some "435/142/99/396/138/415"), (some ⟨2012, 7, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2012, 7, 3, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/287"), (some "435/144/289/396/138"), (some ⟨2014, 12, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2014, 12, 12, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/293"), (some "435/143/337/396/138/393"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/295"), (some "435/143/337/396/138/398"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/297"), (some "435/143/337/396/138/400"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities21, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/13/428/298"), (some "435/143/337/396/138/403"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/299"), (some "435/143/337/396/138/404"), (some ⟨2013, 4, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2013, 4, 22, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/300"), (some "435/142/217/396/138/404"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/0"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/138"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/278"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/301"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/321"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/337"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/354"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/367"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/427/0/422/380"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/13/427/0/422/1"), (some "435/142/217/396/138/405"), (some ⟨2012, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/13/428/0"), (some "435/145/352/396/138/393"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/13/428/278"), (some "435/145/352/396/138/398"), (some ⟨2015, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2015, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/56/427/354/422/354/138"), (some "435/142/122/396/138/393"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/354/422/13"), (some "435/142/122/396/138/398"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/354/422/28"), (some "435/142/122/396/138/400"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities28, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/354/422/264"), (some "435/142/122/396/138/403"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/367/422/337/138"), (some "435/142/125/396/138/393"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/367/422/367"), (some "435/142/125/396/138/398"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/367/422/380"), (some "435/142/125/396/138/400"), (some ⟨2012, 7, 19, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/177/422/138"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/278"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/177/422/301"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/321"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/337"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/354"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/367"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/380"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/1"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/13"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/28"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/44"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/83/138"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/83/301"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/177/422/83/321"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/96"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/108"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/123"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/177/422/139"), (some "435/143/360/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities7, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/56/427/229/422/301"), (some "434/142/56/427/229/422/354/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), none, .whole⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/229/422/337"), (some "434/142/56/427/229/422/354/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), none, .whole⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/0"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/138"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/278"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/301"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/321"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/56/427/299/422/337"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/354"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/367"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/380"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/1"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/13"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/28"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/44"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/56"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/70"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/83"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "434/142/56/427/299/422/96"), (some "435/143/252/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), none, .whole⟩, authorities34, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
