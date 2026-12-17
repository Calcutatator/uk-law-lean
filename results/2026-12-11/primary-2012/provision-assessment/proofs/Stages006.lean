import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"429/143/324/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["397/142/367"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities1 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/302"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/305"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/306"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/308"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/309"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/311"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/314"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/315"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/319"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/320"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/322"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/324"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/326"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/327"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/328"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/329"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/331"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/332"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/333"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/336"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/338"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/342/393"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/344"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/347"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/349"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/278"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/301"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/321"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/337"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/354"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/367"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/380"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/1"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/13"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/351/28"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/44"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/56"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/96"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/108"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/123"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/139"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/164"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/177"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/189"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/201"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/214"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/354/422/351/229"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/351/241"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/353"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/355"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/356"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/358"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/359"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/354/422/361"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/367/423/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/367/423/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/367/423/278"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/427/278/422/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/278/422/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/278/422/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/278/422/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/321"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/337"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/354"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/367"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/380"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/321/422/1"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/13"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/28"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/44"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/56"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/70"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/83"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/96"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/108"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/123"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/321/422/139"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/0"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/427/337/422/138"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/278"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/301"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/321"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/337"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/354"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/337/422/367"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/339"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/341"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/342/398"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/345"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/427/354/422/351/70"), none, (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities1, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
