import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"429/144/39/396/138", ⟨2014, 12, 8, by decide +kernel⟩, ⟨["397/142/321/428/0", "397/142/321/428/138", "397/142/321/428/278", "397/142/321/428/301", "397/142/321/428/321", "397/142/321/428/337", "397/142/321/428/354", "397/142/321/428/367", "397/142/321/428/380", "397/142/321/428/1", "397/142/321/428/13", "397/142/321/428/28", "397/142/321/428/44", "397/142/321/428/56", "397/142/321/428/70", "397/142/321/428/83", "397/142/321/428/96", "397/142/321/428/108", "397/142/321/428/123", "397/142/321/428/139", "397/142/321/428/164", "397/142/321/428/177", "397/142/321/428/189", "397/142/321/428/201", "397/142/321/428/214", "397/142/321/428/229", "397/142/321/428/241", "397/142/321/428/253", "397/142/321/428/264", "397/142/321/428/279", "397/142/321/428/285", "397/142/321/428/287", "397/142/321/428/290", "397/142/321/428/293", "397/142/321/428/295", "397/142/321/428/297", "397/142/321/428/298", "397/142/321/428/299", "397/142/321/428/300", "397/142/321/428/302", "397/142/321/428/305", "397/142/321/428/306", "397/142/321/428/308", "397/142/321/428/309", "397/142/321/428/311", "397/142/321/428/314", "397/142/321/428/315", "397/142/321/428/319", "397/142/321/428/320", "397/142/321/428/322", "397/142/321/428/324", "397/142/321/428/326", "397/142/321/428/327", "397/142/321/428/328", "397/142/321/428/329", "397/142/321/428/331", "397/142/321/428/332", "397/142/321/428/333", "397/142/321/428/336", "397/142/321/428/338", "397/142/321/428/339", "397/142/321/428/341", "397/142/321/428/342", "397/142/321/428/344", "397/142/321/428/345", "397/142/321/428/347", "397/142/321/428/349", "397/142/321/428/351", "397/142/321/428/353", "397/142/321/428/355", "397/142/321/428/356", "397/142/321/428/357", "397/142/321/428/358", "397/142/321/428/359", "397/142/321/428/361", "397/142/321/428/362", "397/142/321/428/363", "397/142/321/428/365", "397/142/321/428/366", "397/142/321/428/368", "397/142/321/428/369", "397/142/321/428/370", "397/142/321/428/371", "397/142/321/428/372", "397/142/321/428/373", "397/142/321/428/375", "397/142/321/428/377", "397/142/321/428/378", "397/142/321/428/379", "397/142/321/428/381", "397/142/321/428/382", "397/142/321/428/383", "397/142/321/428/384", "397/142/321/428/385", "397/142/321/428/386", "397/142/321/428/3", "397/142/321/428/4", "397/142/321/428/6", "397/142/321/428/7", "397/142/321/428/8", "397/142/321/428/9", "397/142/321/428/15", "397/142/321/428/16", "397/142/321/428/20/138", "397/142/321/428/22", "397/142/321/428/25", "397/142/321/428/27", "397/142/321/428/29", "397/142/321/428/31", "397/142/321/427/0", "397/142/321/427/138", "397/142/321/427/301", "397/142/321/427/321"], ["397/142/321/428/327/301", "397/142/321/428/344", "397/142/321/427/321/422/70", "397/142/321/427/321/422/287", "397/142/321/427/321/422/108/354/393"]⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"429/142/235/396/138", ⟨2012, 11, 1, by decide +kernel⟩, ⟨["397/142/321/428/327/301", "397/142/321/428/344", "397/142/321/428/10", "397/142/321/428/11", "397/142/321/428/12", "397/142/321/428/14"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"429/142/213/396/278", ⟨2012, 9, 24, by decide +kernel⟩, ⟨["397/142/354"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"429/143/324/396/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["397/142/367"], []⟩, (some [.scotland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/320"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/322"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/324"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/326"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨none, (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/321/428/327/301"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/328"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/329"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/331"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/332"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/333"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/336"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/338"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/339"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/341"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/342"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/344"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/345"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/347"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/349"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/351"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/353"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/355"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/356"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/357"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/358"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/359"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/361"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/362"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/363"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/365"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/366"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/368"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/369"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/370"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/371"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/372"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/373"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "397/142/354/428/0"), (some "429/142/213/396/278"), (some ⟨2012, 9, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "397/142/354/428/138"), (some "429/142/213/396/278"), (some ⟨2012, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/354/428/278"), (some "429/142/213/396/278"), (some ⟨2012, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/354/428/301"), (some "429/142/213/396/278"), (some ⟨2012, 9, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/367/428/138/0/393"), (some "429/143/324/396/278"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/138/0/403"), (some "429/143/324/396/278"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/138/0/404"), (some "429/143/324/396/278"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/367/428/278/0/393"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/278/0/398"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/337"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/367"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/380"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/1"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/13/321"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/13/337"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/13/354"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/28"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/44"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/56"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/70/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨none, (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .targetUnresolved, [], 5),
  (⟨(some "397/142/367/428/83"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 16 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/96/138/400"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/108"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/123"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/139"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/164"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/177"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/189"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/201/138/398"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/214"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/253"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/264"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/279"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/285"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/293/367"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/293/380"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/300"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/302/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/306/0/393"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/309"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/311"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/314"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/315"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/331/0"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/331/138"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/367/428/332"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/333"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/336"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/338"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/339"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/341"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/342"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/345"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/349"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/351"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/353"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "397/142/367/428/355"), (some "429/143/324/396/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
