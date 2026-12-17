import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/30/396/278/440", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["434/142/380/428/373"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"435/142/219/396/138/393", ⟨2012, 10, 15, by decide +kernel⟩, ⟨["434/142/380/428/377/0", "434/142/380/428/377/138"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/143/126/396/138", ⟨2013, 7, 31, by decide +kernel⟩, ⟨["434/142/380/428/4"], []⟩, none, .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"435/143/126/396/278/398", ⟨2013, 9, 1, by decide +kernel⟩, ⟨["434/142/380/428/6"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/30/396/278/442", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["434/142/380/428/7"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/145/334/396/138/393", ⟨2015, 3, 16, by decide +kernel⟩, ⟨["434/142/380/428/8"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/143/126/396/278/400", ⟨2013, 9, 1, by decide +kernel⟩, ⟨["434/142/380/428/9"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/143/126/396/278/403", ⟨2013, 9, 1, by decide +kernel⟩, ⟨["434/142/380/428/10"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/143/126/396/278/404", ⟨2013, 9, 1, by decide +kernel⟩, ⟨["434/142/380/428/11"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/143/316/396/138/393", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/380/428/12"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/143/316/396/138/398", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/380/428/14"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/142/161/396/321/393", ⟨2012, 11, 25, by decide +kernel⟩, ⟨["434/142/380/428/15"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/142/161/396/321/398", ⟨2012, 11, 25, by decide +kernel⟩, ⟨["434/142/380/428/16"], []⟩, none, .whole⟩]
private def authorities14 : List StartAuthority := [⟨"435/143/316/396/138/400", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/380/428/22/0"], []⟩, none, .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"435/143/316/396/138/404", ⟨2013, 4, 6, by decide +kernel⟩, ⟨["434/142/380/428/22/138"], []⟩, none, .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"435/144/291/396/138", ⟨2014, 12, 16, by decide +kernel⟩, ⟨["434/142/380/427/0/423/354", "434/142/380/427/0/422/367"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"435/143/111/396/138/407", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/0/422/0/0", "434/142/380/427/0/422/0/138", "434/142/380/427/0/422/0/278"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"435/143/111/396/138/408", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/0/422/0/301"], []⟩, none, .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"435/143/111/396/138/413", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/0/422/0/321", "434/142/380/427/0/422/0/337", "434/142/380/427/0/422/0/354", "434/142/380/427/0/422/0/367"], []⟩, none, .whole⟩]
private def authorities20 : List StartAuthority := [⟨"435/143/111/396/138/414", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/0/422/138", "434/142/380/427/0/422/278", "434/142/380/427/0/422/301", "434/142/380/427/0/422/321", "434/142/380/427/0/422/337"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"435/143/111/396/278/398", ⟨2014, 1, 31, by decide +kernel⟩, ⟨["434/142/380/427/0/422/0/301"], []⟩, none, .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"435/142/161/396/278/405", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/301"], []⟩, none, .qualified⟩,
  ⟨"435/142/161/396/278/405", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/301"], []⟩, (some [.england]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/373"), (some "435/142/30/396/278/440"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/375"), (some "435/142/182/396/138/440"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/377/0"), (some "435/142/219/396/138/393"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/377/138"), (some "435/142/219/396/138/393"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/377/278"), (some "435/142/219/396/138/398"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/377/278"), (some "435/142/219/396/278/393"), (some ⟨2012, 12, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/383"), (some "435/142/182/396/278/400"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/384"), (some "435/142/182/396/278/403"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/385"), (some "435/142/182/396/278/404"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/386"), (some "435/142/182/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/387"), (some "435/142/182/396/278/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/388"), (some "435/142/182/396/278/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/389"), (some "435/142/182/396/278/408"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/391"), (some "435/142/182/396/278/413"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/2"), (some "435/142/182/396/278/414"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/3"), (some "435/142/182/396/278/415"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/4"), (some "435/143/126/396/138"), (some ⟨2013, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/4"), (some "435/143/126/396/278/393"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/6"), (some "435/143/126/396/278/398"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/7"), (some "435/142/30/396/278/442"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/8"), (some "435/145/334/396/138/393"), (some ⟨2015, 3, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2015, 3, 16, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/9"), (some "435/143/126/396/278/400"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2013, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/10"), (some "435/143/126/396/278/403"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2013, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/11"), (some "435/143/126/396/278/404"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2013, 9, 1, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/12"), (some "435/143/316/396/138/393"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/14"), (some "435/143/316/396/138/398"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/15"), (some "435/142/161/396/321/393"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 11, 25, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/16"), (some "435/142/161/396/321/398"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities13, .wholeStartAgrees, [⟨2012, 11, 25, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/20"), (some "435/142/182/396/278/416"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/143/166/396/278/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/143/26/396/138/400"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/143/316/396/138/400"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/219/396/138/400"), (some ⟨2012, 10, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/182/396/138/442"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/182/396/278/417"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/161/396/278/403"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/22/0"), (some "435/142/161/396/301/400"), (some ⟨2012, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/161/396/321/400"), (some ⟨2012, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/30/396/278/447"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/0"), (some "435/142/30/396/301/408"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/145/334/396/138/398"), (some ⟨2015, 3, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/143/166/396/278/398"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/143/26/396/138/403"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/143/316/396/138/404"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/142/182/396/138/447"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/142/161/396/278/404"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/142/30/396/278/448"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/22/138"), (some "435/142/30/396/301/413"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/0/422/367"), (some "435/144/291/396/138"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/0"), (some "435/143/111/396/138/407"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/138"), (some "435/143/111/396/138/407"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/278"), (some "435/143/111/396/138/407"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/301"), (some "435/143/111/396/138/408"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/321"), (some "435/143/111/396/138/413"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/337"), (some "435/143/111/396/138/413"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/354"), (some "435/143/111/396/138/413"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/367"), (some "435/143/111/396/138/413"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/138"), (some "435/143/111/396/138/414"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/278"), (some "435/143/111/396/138/414"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/301"), (some "435/143/111/396/138/414"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/0/422/321"), (some "435/143/111/396/138/414"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/337"), (some "435/143/111/396/138/414"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/0/422/0/301"), (some "435/143/111/396/278/398"), (some ⟨2014, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/321"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/337"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/354"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/367"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/380"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/301/422/1"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/13"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/28"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/44"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/56"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/70"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/83"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/96"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/301/422/0"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/138"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/278"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/301"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/301/422/321"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/337"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/354"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/367"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/380"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/1"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/13"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/28"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/44"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/56"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/70"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/301/422/83"), (some "435/142/161/396/278/405"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
