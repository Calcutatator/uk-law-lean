import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"429/142/139/396/138", ⟨2012, 3, 1, by decide +kernel⟩, ⟨["397/142/0"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities2 : List StartAuthority := [⟨"429/143/0/396/138", ⟨2013, 2, 1, by decide +kernel⟩, ⟨["397/142/278"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"429/148/378/396/138", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["397/142/301"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"429/147/303/396/138", ⟨2017, 12, 6, by decide +kernel⟩, ⟨["397/142/301/428/0"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"429/152/317/396/138", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["397/142/321/428/388"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities6 : List StartAuthority := [⟨"429/144/39/396/138", ⟨2014, 12, 8, by decide +kernel⟩, ⟨["397/142/321/428/0", "397/142/321/428/138", "397/142/321/428/278", "397/142/321/428/301", "397/142/321/428/321", "397/142/321/428/337", "397/142/321/428/354", "397/142/321/428/367", "397/142/321/428/380", "397/142/321/428/1", "397/142/321/428/13", "397/142/321/428/28", "397/142/321/428/44", "397/142/321/428/56", "397/142/321/428/70", "397/142/321/428/83", "397/142/321/428/96", "397/142/321/428/108", "397/142/321/428/123", "397/142/321/428/139", "397/142/321/428/164", "397/142/321/428/177", "397/142/321/428/189", "397/142/321/428/201", "397/142/321/428/214", "397/142/321/428/229", "397/142/321/428/241", "397/142/321/428/253", "397/142/321/428/264", "397/142/321/428/279", "397/142/321/428/285", "397/142/321/428/287", "397/142/321/428/290", "397/142/321/428/293", "397/142/321/428/295", "397/142/321/428/297", "397/142/321/428/298", "397/142/321/428/299", "397/142/321/428/300", "397/142/321/428/302", "397/142/321/428/305", "397/142/321/428/306", "397/142/321/428/308", "397/142/321/428/309", "397/142/321/428/311", "397/142/321/428/314", "397/142/321/428/315", "397/142/321/428/319", "397/142/321/428/320", "397/142/321/428/322", "397/142/321/428/324", "397/142/321/428/326", "397/142/321/428/327", "397/142/321/428/328", "397/142/321/428/329", "397/142/321/428/331", "397/142/321/428/332", "397/142/321/428/333", "397/142/321/428/336", "397/142/321/428/338", "397/142/321/428/339", "397/142/321/428/341", "397/142/321/428/342", "397/142/321/428/344", "397/142/321/428/345", "397/142/321/428/347", "397/142/321/428/349", "397/142/321/428/351", "397/142/321/428/353", "397/142/321/428/355", "397/142/321/428/356", "397/142/321/428/357", "397/142/321/428/358", "397/142/321/428/359", "397/142/321/428/361", "397/142/321/428/362", "397/142/321/428/363", "397/142/321/428/365", "397/142/321/428/366", "397/142/321/428/368", "397/142/321/428/369", "397/142/321/428/370", "397/142/321/428/371", "397/142/321/428/372", "397/142/321/428/373", "397/142/321/428/375", "397/142/321/428/377", "397/142/321/428/378", "397/142/321/428/379", "397/142/321/428/381", "397/142/321/428/382", "397/142/321/428/383", "397/142/321/428/384", "397/142/321/428/385", "397/142/321/428/386", "397/142/321/428/3", "397/142/321/428/4", "397/142/321/428/6", "397/142/321/428/7", "397/142/321/428/8", "397/142/321/428/9", "397/142/321/428/15", "397/142/321/428/16", "397/142/321/428/20/138", "397/142/321/428/22", "397/142/321/428/25", "397/142/321/428/27", "397/142/321/428/29", "397/142/321/428/31", "397/142/321/427/0", "397/142/321/427/138", "397/142/321/427/301", "397/142/321/427/321"], ["397/142/321/428/327/301", "397/142/321/428/344", "397/142/321/427/321/422/70", "397/142/321/427/321/422/287", "397/142/321/427/321/422/108/354/393"]⟩, (some [.scotland]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"429/142/235/396/138", ⟨2012, 11, 1, by decide +kernel⟩, ⟨["397/142/321/428/327/301", "397/142/321/428/344", "397/142/321/428/10", "397/142/321/428/11", "397/142/321/428/12", "397/142/321/428/14"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/427/138/422/28"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/44"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/56"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/70"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/83"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/96"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/108"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities0, .dateUnresolved, [], 1),
  (⟨(some "397/142/0/428/0"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/138"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/278"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/301"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/321"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/0/428/337"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/354"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/367"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/380"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/1"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/0/428/13"), (some "429/142/139/396/138"), (some ⟨2012, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/0"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/138"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/278"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/301"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/321"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/337"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/278/428/354"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/367"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/380"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/1/0"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/1/138"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/1/278"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/1/301"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/428/1/321"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/0"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/138"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/278"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/301"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/278/427/0/422/321"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/337"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/354"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/367"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/380"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/1"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/13"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/28"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/0/422/44"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/138"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/278"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/301"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/278/427/138/422/321"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/337"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/354"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/367"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/380"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/138/422/1"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/278/427/278"), (some "429/143/0/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/301/428/0"), (some "429/148/378/396/138"), (some ⟨2018, 5, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/301/428/138"), (some "429/148/378/396/138"), (some ⟨2018, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/301/428/278"), (some "429/148/378/396/138"), (some ⟨2018, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/301/428/301"), (some "429/148/378/396/138"), (some ⟨2018, 5, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "397/142/301/428/0"), (some "429/147/303/396/138"), (some ⟨2017, 12, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/388"), (some "429/152/317/396/138"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/375"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/377"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/378"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/379"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/381"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/382"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/383"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/384"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/385"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/386"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/387/0"), none, (some ⟨2014, 5, 11, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/387/0"), none, (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 2),
  (⟨none, none, (some ⟨2014, 5, 11, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 3),
  (⟨(some "397/142/321/428/388"), none, (some ⟨2014, 3, 22, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/388"), none, (some ⟨2014, 5, 11, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/389"), none, (some ⟨2014, 5, 11, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/389"), none, (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/391"), none, (some ⟨2014, 3, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/2"), none, (some ⟨2014, 3, 22, by decide +kernel⟩), none, .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/321/428/3"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/4"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/6"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/321/428/7"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/8"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/9"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/10"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/11"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/12"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/14"), (some "429/142/235/396/138"), (some ⟨2012, 11, 1, by decide +kernel⟩), none, .whole⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/15"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/16"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/20/138"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/22"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "397/142/321/428/25"), (some "429/144/39/396/138"), (some ⟨2014, 12, 8, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
