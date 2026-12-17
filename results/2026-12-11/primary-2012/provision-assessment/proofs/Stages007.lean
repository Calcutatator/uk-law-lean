import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"429/143/315/396/138", ⟨2013, 2, 15, by decide +kernel⟩, ⟨["397/142/367/427/354/422/290/70"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/351/83"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "397/142/367/427/354/422/290/70"), (some "429/143/315/396/138"), (some ⟨2013, 2, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/138/0/398"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 2),
  (⟨(some "397/142/367/428/359/138/398"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/361/0"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/361/278"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/361/301"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/362"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/363"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/366"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/368"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/373"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/2"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/27"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/44/278"), none, (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/321"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/13/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/13/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/13/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/13/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/70/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/70/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/70/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/96/138/400"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/96/138/403"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/229"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/241"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/287"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/290"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/321"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/293/337"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/293/354"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/295"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/297"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/305"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/367/428/308"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/319"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/320"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/322"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/324"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/326"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/327"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/328"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/329"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/331/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/344"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/347"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/377"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/20"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/25"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/31"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/32/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/32/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/40/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/0"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/138"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/278"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/301"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/321"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/337"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/354"), (some "429/143/288/396/138/393"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "429/143/288/396/278/393"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/380/428/367/138"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/367/138"), (some "429/143/288/396/278/393"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/380"), (some "429/143/288/396/278/393"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/1"), (some "429/143/288/396/138/398"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/13"), (some "429/143/288/396/138/398"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/28"), (some "429/143/288/396/138/398"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/44"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 8),
  (⟨(some "397/142/380/428/56/278/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/56/278/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/70"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/83"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/96/301/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/96/301/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/108"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 19 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/123"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/139"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/164"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/177"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/189/278/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/189/278/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/201/138/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/201/138/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/214/138/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/214/138/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/229/138/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/229/138/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
