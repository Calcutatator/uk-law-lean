import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/266/396/138/430", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/177"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/143/313/396/301/404", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/427/189"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/143/313/396/301/405", ⟨2013, 4, 8, by decide +kernel⟩, ⟨["434/142/1/427/201"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/177/422/354"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/367"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/380"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/1"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/13"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/28"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/44"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/56"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/70"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/83"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/96"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/108"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/177/422/123"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/139"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/164"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/177"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/189"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/201"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/214"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/229"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/241"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/253"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/264"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/279"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/177/422/285"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/287"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/290"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/293"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/295"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/297"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/298"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/299"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/177/422/300"), (some "435/142/266/396/138/430"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/189/422/0"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/138"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/278"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/189/422/301"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/321"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/337"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/354"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/367"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/380"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/1"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/13"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/28"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/44"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/56"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/189/422/70"), (some "435/143/313/396/301/404"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/201/422/0"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/138"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/278"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/301"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/321"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/337"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/354"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/367"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/380"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/1"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/13"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/28"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/201/422/44"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/56"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/70"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/83"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/96"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/108"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/123"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/139"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/164"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/177"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/189"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/201"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/201/422/214"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/229"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/241"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/253"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/264"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/279"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/285"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/1/427/201/422/287"), (some "435/143/313/396/301/405"), (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2013, 4, 8, by decide +kernel⟩], 1),
  (⟨none, (some "435/144/307/396/138/400"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨none, (some "435/144/307/396/138/400"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .targetUnresolved, [], 9),
  (⟨none, (some "435/144/307/396/138/400"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .targetUnresolved, [], 6),
  (⟨(some "434/142/1/427/214/423/138"), (some "435/144/307/396/138/400"), (some ⟨2014, 3, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 25 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/229/422/0"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/138"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/278"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/301"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/321"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/337"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/354"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/367"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/380"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/1"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/13"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/1/427/229/422/28"), (some "435/142/250/396/138/405"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
