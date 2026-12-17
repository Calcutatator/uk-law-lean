import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/142/266/396/138/413", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/28"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"435/142/266/396/138/414", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/44"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/266/396/138/415", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/56"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/266/396/138/416", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/70"], []⟩, none, .whole⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/266/396/138/417", ⟨2012, 12, 3, by decide +kernel⟩, ⟨["434/142/1/427/83"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/28/422/96"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/108"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/123"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/139"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/164"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/177"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/189"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/201"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/214"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/229"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/241"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/253"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/28/422/264"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/279"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/285"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/287"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/290"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/293"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/295"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/297"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/298"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/299"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/300"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/302"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/28/422/305"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/306"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/308"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/309"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/311"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/314"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/315"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/319"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/320"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/322"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/324"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/326"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/28/422/327"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/328"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/329"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/331"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/332"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/28/422/333"), (some "435/142/266/396/138/413"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/0"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/138"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/278"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/301"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/321"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/337"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/44/422/354"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/367"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/380"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/1"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/13"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/28"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/44/422/44"), (some "435/142/266/396/138/414"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/0"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/138"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/278"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/301"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/321"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/56/422/337"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/354"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/367"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/380"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/1"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/13"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/28"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/44"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/56"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/70"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/83"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/56/422/96"), (some "435/142/266/396/138/415"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/70/422/0"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/138"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/278"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/301"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/321"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/337"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/70/422/354"), (some "435/142/266/396/138/416"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/0"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/138"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/278"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/301"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/321"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/1/427/83/422/337"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/354"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/367"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/380"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/1"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/13"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/28"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/44"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/56"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/70"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/83"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "434/142/1/427/83/422/96"), (some "435/142/266/396/138/417"), (some ⟨2012, 12, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
