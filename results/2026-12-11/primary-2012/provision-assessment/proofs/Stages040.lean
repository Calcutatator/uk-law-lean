import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/30/396/301/414", ⟨2012, 7, 10, by decide +kernel⟩, ⟨["434/142/380/427/380/423/321", "434/142/380/427/380/422/164", "434/142/380/427/380/422/177", "434/142/380/427/380/422/189", "434/142/380/427/380/422/201", "434/142/380/427/380/422/214", "434/142/380/427/380/422/229", "434/142/380/427/380/422/241", "434/142/380/427/380/422/253", "434/142/380/427/380/422/264", "434/142/380/427/380/422/279", "434/142/380/427/380/422/285", "434/142/380/427/380/422/287", "434/142/380/427/380/422/290", "434/142/380/427/380/422/293"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/145/334/396/138/400", ⟨2015, 3, 16, by decide +kernel⟩, ⟨["434/142/380/427/1/423/367"], []⟩, none, .qualified⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/166/396/278/403", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/427/1/423/0"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/143/26/396/138/405", ⟨2013, 6, 17, by decide +kernel⟩, ⟨["434/142/380/427/1/423/337"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities4 : List StartAuthority := []
private def authorities5 : List StartAuthority := [⟨"435/142/161/396/278/407", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/380/427/1/423/278"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/30/396/278/399", ⟨2012, 7, 1, by decide +kernel⟩, ⟨["434/142/380/427/1/423/138"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/30/396/301/415", ⟨2012, 7, 10, by decide +kernel⟩, ⟨["434/142/380/427/1/423/301"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/143/111/396/138/393", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/428/0", "434/142/380/428/138", "434/142/380/428/278", "434/142/380/428/301", "434/142/380/428/321", "434/142/380/428/337", "434/142/380/428/354", "434/142/380/428/367", "434/142/380/428/380", "434/142/380/428/1", "434/142/380/428/13", "434/142/380/428/28"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/143/111/396/138/398", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/428/44"], []⟩, none, .qualified⟩]
private def authorities10 : List StartAuthority := [⟨"435/143/111/396/278/393", ⟨2014, 1, 31, by decide +kernel⟩, ⟨["434/142/380/428/44"], []⟩, none, .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"435/143/111/396/138/400", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/428/56"], []⟩, none, .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"435/143/111/396/138/403", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/428/70", "434/142/380/428/83", "434/142/380/428/96", "434/142/380/428/108", "434/142/380/428/123"], []⟩, none, .whole⟩]
private def authorities13 : List StartAuthority := [⟨"435/143/111/396/138/404", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["434/142/380/428/139"], []⟩, none, .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"435/148/41/396/138", ⟨2019, 4, 6, by decide +kernel⟩, ⟨["434/142/1/428/309"], []⟩, none, .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"435/142/266/396/138/393", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/342", "434/142/1/428/344", "434/142/1/428/345", "434/142/1/428/347", "434/142/1/428/349", "434/142/1/428/351", "434/142/1/428/353", "434/142/1/428/355", "434/142/1/428/356", "434/142/1/428/357", "434/142/1/428/358", "434/142/1/428/359", "434/142/1/428/361", "434/142/1/428/362", "434/142/1/428/363", "434/142/1/428/365", "434/142/1/428/366", "434/142/1/428/368", "434/142/1/428/369", "434/142/1/428/370", "434/142/1/428/371", "434/142/1/428/372", "434/142/1/428/373", "434/142/1/428/375", "434/142/1/428/377", "434/142/1/428/378", "434/142/1/428/379"], ["434/142/1/428/349/138/393", "434/142/1/428/349/321/393", "434/142/1/428/362", "434/142/1/428/363", "434/142/1/428/365/278", "434/142/1/428/373", "434/142/1/428/375", "434/142/1/428/377", "434/142/1/428/378"]⟩, none, .whole⟩,
  ⟨"435/142/266/396/138/393", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/365/278"], []⟩, none, .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"435/145/323/396/138", ⟨2015, 3, 12, by decide +kernel⟩, ⟨["434/142/1/428/373/0", "434/142/1/428/373/138", "434/142/1/428/373/301"], []⟩, none, .whole⟩]
private def authorities17 : List StartAuthority := [⟨"435/144/43/396/138/398", ⟨2014, 5, 28, by decide +kernel⟩, ⟨["434/142/1/428/375"], []⟩, none, .whole⟩]
private def authorities18 : List StartAuthority := [⟨"435/144/43/396/138/400", ⟨2014, 5, 28, by decide +kernel⟩, ⟨["434/142/1/428/377"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"435/143/313/396/301/393", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/428/378"], []⟩, none, .whole⟩]
private def authorities20 : List StartAuthority := [⟨"435/142/266/396/138/398", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/381", "434/142/1/423/278/402/138"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"435/142/266/396/138/400", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/382", "434/142/1/428/383", "434/142/1/428/384", "434/142/1/428/385", "434/142/1/428/386", "434/142/1/428/387", "434/142/1/428/388", "434/142/1/428/389", "434/142/1/428/391", "434/142/1/428/2", "434/142/1/428/3", "434/142/1/428/4", "434/142/1/428/6", "434/142/1/428/7", "434/142/1/428/8", "434/142/1/428/9", "434/142/1/428/10", "434/142/1/423/278/402/278"], []⟩, none, .whole⟩]
private def authorities22 : List StartAuthority := [⟨"435/142/266/396/138/403", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/11", "434/142/1/428/12", "434/142/1/428/14", "434/142/1/428/15", "434/142/1/428/16", "434/142/1/428/18", "434/142/1/428/20", "434/142/1/428/22", "434/142/1/428/23", "434/142/1/428/24", "434/142/1/428/25", "434/142/1/428/27", "434/142/1/428/29", "434/142/1/428/31"], ["434/142/1/428/27"]⟩, none, .whole⟩]
private def authorities23 : List StartAuthority := [⟨"435/142/266/396/138/404", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/428/32", "434/142/1/428/33", "434/142/1/428/34", "434/142/1/428/36", "434/142/1/428/38", "434/142/1/428/39", "434/142/1/428/40", "434/142/1/423/278/402/321"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/380/422/285"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/287"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/290"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/380/422/293"), (some "435/142/30/396/301/414"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/1/423/367"), (some "435/145/334/396/138/400"), (some ⟨2015, 3, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/1/423/0"), (some "435/143/166/396/278/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/427/1/423/337"), (some "435/143/26/396/138/405"), (some ⟨2013, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "434/142/380/427/1/423/380"), (some "435/143/316/396/138/405"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/1/423/321"), (some "435/142/182/396/138/399"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/1/423/337"), (some "435/142/182/396/138/401"), (some ⟨2012, 9, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/1/423/278"), (some "435/142/161/396/278/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/427/1/423/138"), (some "435/142/30/396/278/399"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 7, 1, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/427/1/423/354"), (some "435/142/30/396/278/401"), (some ⟨2012, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/427/1/423/301"), (some "435/142/30/396/301/415"), (some ⟨2012, 7, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 7, 10, by decide +kernel⟩], 1),
  (⟨(some "434/142/380/428/0"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/138"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/278"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/301"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/321"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/337"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/354"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/367"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/380"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/1"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/13"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/28"), (some "435/143/111/396/138/393"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/44"), (some "435/143/111/396/138/398"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/44"), (some "435/143/111/396/278/393"), (some ⟨2014, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/56"), (some "435/143/111/396/138/400"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/70"), (some "435/143/111/396/138/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/83"), (some "435/143/111/396/138/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/96"), (some "435/143/111/396/138/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/108"), (some "435/143/111/396/138/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/123"), (some "435/143/111/396/138/403"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/0"), (some "435/142/182/396/278/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/139/1"), (some "435/142/182/396/278/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/380/428/139/13"), (some "435/142/182/396/278/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/380/428/139/138"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/278"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/301"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/321"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/337"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/354"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/367"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/380/428/139/380"), (some "435/143/111/396/138/404"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/362"), (some "435/151/318/396/138"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/309"), (some "435/148/41/396/138"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/362"), none, (some ⟨2017, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .targetUnresolved, [], 2),
  (⟨(some "434/142/1/428/365/278"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/366"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/368"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/369"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/370"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/371"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/372"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/373/0"), (some "435/145/323/396/138"), (some ⟨2015, 3, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2015, 3, 12, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/373/138"), (some "435/145/323/396/138"), (some ⟨2015, 3, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2015, 3, 12, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/373/301"), (some "435/145/323/396/138"), (some ⟨2015, 3, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2015, 3, 12, by decide +kernel⟩], 1),
  (⟨none, (some "435/144/43/396/138/393"), (some ⟨2014, 5, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .targetUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/375"), (some "435/144/43/396/138/398"), (some ⟨2014, 5, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .wholeStartAgrees, [⟨2014, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/377"), (some "435/144/43/396/138/400"), (some ⟨2014, 5, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2014, 5, 28, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/378"), (some "435/143/313/396/301/393"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/379"), (some "435/142/266/396/138/393"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/381"), (some "435/142/266/396/138/398"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/382"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/383"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/384"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/385"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/386"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/387"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/388"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/389"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/391"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/2"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/3"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/4"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/6"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/7"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/8"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/9"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/10"), (some "435/142/266/396/138/400"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/11"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/12"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/14"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/15"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/16"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/18"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/20"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/22"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/23"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/24"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/25"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/29"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/31"), (some "435/142/266/396/138/403"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/32"), (some "435/142/266/396/138/404"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
