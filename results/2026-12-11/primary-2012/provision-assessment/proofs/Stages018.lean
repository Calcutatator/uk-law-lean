import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/271/396/138/278", ⟨2012, 11, 27, by decide +kernel⟩, ⟨["434/142/321/428/388/0", "434/142/321/428/388/138", "434/142/321/428/388/278", "434/142/321/428/388/301"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/271/396/138/301", ⟨2013, 4, 15, by decide +kernel⟩, ⟨["434/142/321/428/388/321", "434/142/321/428/388/337"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/35/396/138/321/398", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/321/428/8/301"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/35/396/138/301/400", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["434/142/321/428/9"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/146/325/396/301/398", ⟨2016, 5, 24, by decide +kernel⟩, ⟨["434/142/321/428/16/278", "434/142/321/428/16/301", "434/142/321/428/16/321", "434/142/321/428/16/337"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/376/396/138/278/393", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/18"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/376/396/138/278/398", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/20"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/142/376/396/138/278/400", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/22"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/142/35/396/138/321/400", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/321/428/23/0"], []⟩, none, .remainder⟩]
private def authorities10 : List StartAuthority := [⟨"435/142/35/396/138/0/398", ⟨2012, 5, 10, by decide +kernel⟩, ⟨["434/142/321/428/23/138"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/365/337"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/0"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/138"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/321"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/337"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/365/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/0"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/138"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/321"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/337"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/0"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/366/138"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/321"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/337"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/366/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/368"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/369"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/370"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/370"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/0"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/138"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/371/278"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/0"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/138"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/278"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/371/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/372"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/372"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/373"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/375"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/377"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/377"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/377"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/378"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/378"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/379"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/379"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/382"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/382"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/321/428/382"), (some "435/143/296/396/278/403"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/382"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/383"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/384"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/385"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/386"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/386"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/386"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/387"), (some "435/142/271/396/138/138"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/387"), (some "435/142/271/396/138/138"), (some ⟨2013, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/388/0"), (some "435/142/271/396/138/278"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/388/138"), (some "435/142/271/396/138/278"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/388/278"), (some "435/142/271/396/138/278"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/388/301"), (some "435/142/271/396/138/278"), (some ⟨2012, 11, 27, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/388/321"), (some "435/142/271/396/138/301"), (some ⟨2013, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/388/337"), (some "435/142/271/396/138/301"), (some ⟨2013, 4, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 15, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/389"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/391"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/2"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/3/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/3/138"), (some "435/143/296/396/301/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/321/428/4/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/337"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/4/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/7"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/0"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/8/0"), none, (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/0"), (some "435/142/35/396/138/321/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/278"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/321"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/337"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/8/301"), (some "435/142/35/396/138/321/398"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/8/354"), none, (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/9"), (some "435/142/35/396/138/301/400"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/14"), (some "435/143/37/396/278"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/14"), (some "435/143/37/396/278"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/16/0"), (some "435/146/325/396/278"), (some ⟨2016, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/16/138"), (some "435/146/325/396/278"), (some ⟨2016, 4, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/16/0"), (some "435/146/325/396/301/393"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/16/138"), (some "435/146/325/396/301/393"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/16/278"), (some "435/146/325/396/301/398"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2016, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/16/301"), (some "435/146/325/396/301/398"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2016, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/16/321"), (some "435/146/325/396/301/398"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2016, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/16/337"), (some "435/146/325/396/301/398"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2016, 5, 24, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/18"), (some "435/142/376/396/138/278/393"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/20"), (some "435/142/376/396/138/278/398"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/22"), (some "435/142/376/396/138/278/400"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/23/0"), (some "435/142/35/396/138/0/393"), (some ⟨2012, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/23/0"), (some "435/142/35/396/138/321/400"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities9, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/321/428/23/138"), (some "435/142/35/396/138/0/398"), (some ⟨2012, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2012, 5, 10, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
