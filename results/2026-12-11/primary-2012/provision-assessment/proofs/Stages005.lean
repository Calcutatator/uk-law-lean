import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"429/143/324/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["397/142/367"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/356"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/357"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/358"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/361/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/365"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/369/0/393"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/370"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/371"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/375"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/377"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/381"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/382"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/383"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/384"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/385"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/386"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/387"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/388"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/3/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/4"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/6"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/7"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/8"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/9"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/10"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/11"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/12"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/14"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/15"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/16"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/20"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/22"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/23"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/27"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/29"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/40/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/40/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/138/422/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/138/422/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/278"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/301"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/321"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/337"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/354"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/367"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/380"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/1"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/13"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/28"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/44/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/44/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/44/301"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/44/321"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/56"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/70"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/83"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/96"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/108"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/123"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/139"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/164"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/177"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/189"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/201"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/214"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/229"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/241"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/253"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/264"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/279"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/285"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/287"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/278"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/301"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/321"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/337"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/354"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/367"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/380"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/1"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/290/13"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/28"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/44"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/56"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/83"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/290/96"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/293"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/295"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/297"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/298"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/299"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/300"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
