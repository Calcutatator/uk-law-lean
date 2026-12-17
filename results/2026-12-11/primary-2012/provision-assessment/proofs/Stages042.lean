import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/143/313/396/278/407", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/321"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/143/313/396/278/408", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/1/427/337"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/204/396/138/406", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/427/354"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/204/396/138/407", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/1/427/367"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/266/396/138/406", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/380"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/302"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/305"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/306"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/308"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/309"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/311"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/314"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/315"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/319"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/320"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/322"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/324"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/326"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/327"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/328"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/329"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/331"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/332"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/333"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/336"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/338"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/339"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/341"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/342"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/321/422/344"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/345"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/347"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/349"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/351"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/353"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/355"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/422/356"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/321/423/138"), (some "435/143/313/396/278/407"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/337/422/0"), (some "435/143/313/396/278/408"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/337/422/138"), (some "435/143/313/396/278/408"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/337/422/278"), (some "435/143/313/396/278/408"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/337/422/301"), (some "435/143/313/396/278/408"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/354/422/0"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/138"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/278"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/301"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/321"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/337"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/354"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/367"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/380"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/1"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/13"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/354/422/28"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/44"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/56"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/70"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/83"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/96"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/108"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/123"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/139"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/164"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/177"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/354/422/189"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/354/422/201"), (some "435/142/204/396/138/406"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/0"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/138"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/278"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/301"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/321"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/337"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/354"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/367"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/380"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/1"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/13"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/367/422/28"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/44"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/56"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/70"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/367/422/83"), (some "435/142/204/396/138/407"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities3, .wholeStartAgrees, [⟨2012, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/380/422/0"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/138"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/278"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/301"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/321"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/337"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/354"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/380/422/367"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/380"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/1"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/13"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/28"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/44"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/56"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/70"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/83"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/96"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/108"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/380/422/123"), (some "435/142/266/396/138/406"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
