import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/250/396/138/406", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/241"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/313/396/278/393", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/428/0", "434/142/1/428/138", "434/142/1/428/278", "434/142/1/428/301", "434/142/1/428/321", "434/142/1/428/337", "434/142/1/428/354", "434/142/1/428/367", "434/142/1/428/380", "434/142/1/428/1", "434/142/1/428/13", "434/142/1/428/28", "434/142/1/428/44", "434/142/1/428/56", "434/142/1/428/70", "434/142/1/428/83", "434/142/1/428/96", "434/142/1/428/108", "434/142/1/428/123", "434/142/1/428/139", "434/142/1/428/164", "434/142/1/428/177", "434/142/1/428/189", "434/142/1/428/201", "434/142/1/428/214", "434/142/1/428/229", "434/142/1/428/241", "434/142/1/428/253", "434/142/1/428/264", "434/142/1/428/279", "434/142/1/428/285", "434/142/1/428/287", "434/142/1/428/290", "434/142/1/428/293", "434/142/1/428/295", "434/142/1/428/297", "434/142/1/428/298", "434/142/1/428/299", "434/142/1/428/300", "434/142/1/428/302", "434/142/1/428/305", "434/142/1/428/306", "434/142/1/428/308"], ["434/142/1/428/123/301"]⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"435/143/313/396/138/393", ⟨2013, 3, 4, by decide +kernel⟩, ⟨["434/142/1/428/299/138"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/204/396/138/393", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/311/0", "434/142/1/428/311/367"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"435/143/363/396/138/138", ⟨2013, 1, 19, by decide +kernel⟩, ⟨["434/142/1/428/319"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/143/364/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/428/320", "434/142/1/428/322", "434/142/1/428/324", "434/142/1/428/326", "434/142/1/428/327", "434/142/1/428/328"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/204/396/138/398", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/428/329"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/143/313/396/278/398", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/428/331"], []⟩, none, .whole⟩]
private def authorities9 : List StartAuthority := [⟨"435/143/313/396/278/400", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/428/332"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"435/143/313/396/138/398", ⟨2013, 3, 4, by decide +kernel⟩, ⟨["434/142/1/428/333"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"435/143/313/396/278/403", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/428/336"], []⟩, none, .whole⟩]
private def authorities12 : List StartAuthority := [⟨"435/143/313/396/138/400", ⟨2013, 3, 4, by decide +kernel⟩, ⟨["434/142/1/428/338"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/229/422/44"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/56"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/70"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/83"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/96"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/108"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/139"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/164"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/177"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/189"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/201"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/214"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/229/422/229"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/241"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/253"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/264"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/279"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/285"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/241/422/0"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/138"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/278"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/301"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/321"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/337"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/241/422/354"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/367"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/380"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/1"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/241/422/13"), (some "435/142/250/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/309"), (some "435/146/294/396/138"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/314"), (some "435/146/294/396/138"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/0"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/138"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/278"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/301"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/321"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/337"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/354"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/367"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/380"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/1"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/13"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/28"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/44"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/56"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/70"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/83"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/96"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/108"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨none, (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .targetUnresolved, [], 2),
  (⟨(some "434/142/1/428/139"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/164"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/177"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/189"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/201"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/214"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/229"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/241"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/253"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/264"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/279"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/285"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/287"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/290"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/293"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/295"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/297"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/298"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/299/138"), (some "435/143/313/396/138/393"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/300"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/302"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/305"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/306"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/308"), (some "435/143/313/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/428/309"), (some "435/143/363/396/138/0/393"), (some ⟨2013, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/309"), (some "435/143/363/396/278/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/311/0"), (some "435/142/204/396/138/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/311/367"), (some "435/142/204/396/138/393"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨none, (some "435/143/363/396/138/0/398"), (some ⟨2013, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨none, (some "435/143/363/396/278/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "434/142/1/428/314"), (some "435/143/363/396/138/0/400"), (some ⟨2013, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/314"), (some "435/143/363/396/278/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/315"), (some "435/143/363/396/278/403"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/428/319"), (some "435/143/363/396/138/138"), (some ⟨2013, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2013, 1, 19, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/428/320"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/322"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/324"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/326"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/327"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/328"), (some "435/143/364/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/329"), (some "435/142/204/396/138/398"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/331"), (some "435/143/313/396/278/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/332"), (some "435/143/313/396/278/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/333"), (some "435/143/313/396/138/398"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/336"), (some "435/143/313/396/278/403"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2013, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/428/338"), (some "435/143/313/396/138/400"), (some ⟨2013, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2013, 3, 4, by decide +kernel⟩], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
