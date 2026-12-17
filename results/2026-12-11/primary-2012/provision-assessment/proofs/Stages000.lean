import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"395/142/0/428/278/398", ⟨2012, 11, 13, by decide +kernel⟩, ⟨["395/142/0"], []⟩, none, .whole⟩]
private def authorities1 : List StartAuthority := [⟨"441/145/5/396/138/393", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/0"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := []
private def authorities3 : List StartAuthority := [⟨"441/145/5/396/138/398", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/138"], []⟩, (some [.wales]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"441/145/5/396/138/400", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/278"], []⟩, (some [.wales]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"441/145/5/396/138/403", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/301"], []⟩, (some [.wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"441/145/5/396/138/404", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/321"], []⟩, (some [.wales]), .whole⟩]
private def authorities7 : List StartAuthority := [⟨"441/145/5/396/138/405", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/337", "395/142/138/427/0/423/0", "395/142/138/427/0/422/0"], []⟩, (some [.wales]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"441/145/5/396/138/406", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/354"], []⟩, (some [.wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"441/145/5/396/138/407", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/367"], []⟩, (some [.wales]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"441/144/170/396/138/393", ⟨2014, 8, 15, by decide +kernel⟩, ⟨["395/142/138/428/380"], []⟩, none, .whole⟩]
private def authorities11 : List StartAuthority := [⟨"441/145/5/396/138/408", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/1"], []⟩, (some [.wales]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"441/145/5/396/138/413", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/13"], []⟩, (some [.wales]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"441/145/5/396/138/414", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/28"], []⟩, (some [.wales]), .remainder⟩,
  ⟨"441/145/5/396/138/414", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/427/0/423/138", "395/142/138/427/0/422/138"], []⟩, (some [.wales]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"441/144/170/396/138/398", ⟨2014, 8, 15, by decide +kernel⟩, ⟨["395/142/138/428/28/44"], []⟩, none, .whole⟩]
private def authorities15 : List StartAuthority := [⟨"441/145/5/396/138/415", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/44"], []⟩, (some [.wales]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"441/145/5/396/138/416", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/56"], []⟩, (some [.wales]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"441/145/5/396/138/417", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/70"], []⟩, (some [.wales]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"441/144/170/396/138/404", ⟨2014, 8, 15, by decide +kernel⟩, ⟨["395/142/138/428/83"], []⟩, none, .whole⟩]
private def authorities19 : List StartAuthority := [⟨"441/145/5/396/138/420", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/96"], []⟩, (some [.wales]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"395/142/138/428/177/0/393", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["395/142/138/428/108/0"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"441/145/5/396/138/421", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/108"], []⟩, (some [.wales]), .remainder⟩]
private def authorities22 : List StartAuthority := [⟨"441/145/5/396/138/424", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/123"], []⟩, (some [.wales]), .whole⟩]
private def authorities23 : List StartAuthority := [⟨"441/145/5/396/138/425", ⟨2015, 3, 31, by decide +kernel⟩, ⟨["395/142/138/428/139", "395/142/138/427/138/422/0", "395/142/138/427/138/422/138", "395/142/138/427/138/422/278", "395/142/138/427/138/422/301", "395/142/138/427/138/422/321", "395/142/138/427/138/422/337", "395/142/138/427/138/422/354", "395/142/138/427/138/422/367", "395/142/138/427/138/422/380/0", "395/142/138/427/138/422/380/138", "395/142/138/427/138/422/380/278", "395/142/138/427/138/422/380/321", "395/142/138/427/138/422/1", "395/142/138/427/138/422/13", "395/142/138/427/138/422/28", "395/142/138/427/138/422/44", "395/142/138/427/138/422/56", "395/142/138/427/138/422/70", "395/142/138/427/138/422/83", "395/142/138/427/138/422/96", "395/142/138/427/138/422/108"], []⟩, (some [.wales]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"395/142/138/428/177/0/398", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["395/142/138/428/164"], []⟩, none, .whole⟩]
private def authorities25 : List StartAuthority := [⟨"395/142/138/428/177/0/400", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["395/142/138/428/177"], []⟩, none, .whole⟩]
private def authorities26 : List StartAuthority := [⟨"395/142/138/428/177/0/403", ⟨2012, 11, 30, by decide +kernel⟩, ⟨["395/142/138/428/189"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"441/148/330/396/138", ⟨2018, 5, 8, by decide +kernel⟩, ⟨["395/142/138/427/138/422/380/301"], []⟩, (some [.wales]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/0/428/0"), (some "395/142/0/428/278/398"), (some ⟨2012, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 11, 13, by decide +kernel⟩], 1),
  (⟨(some "395/142/0/428/138"), (some "395/142/0/428/278/398"), (some ⟨2012, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 11, 13, by decide +kernel⟩], 1),
  (⟨(some "395/142/0/428/278"), (some "395/142/0/428/278/398"), (some ⟨2012, 11, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 11, 13, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/0"), (some "441/145/5/396/138/393"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/0"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/138"), (some "441/145/5/396/138/398"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/138"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/278"), (some "441/145/5/396/138/400"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/278"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/301"), (some "441/145/5/396/138/403"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/301"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/321"), (some "441/145/5/396/138/404"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/428/321"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/337"), (some "441/145/5/396/138/405"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/337"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/354"), (some "441/145/5/396/138/406"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/354"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/367"), (some "441/145/5/396/138/407"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/367"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/380"), (some "441/144/170/396/138/393"), (some ⟨2014, 8, 15, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities10, .wholeStartAgrees, [⟨2014, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/380"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/1"), (some "441/145/5/396/138/408"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/1"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/13"), (some "441/145/5/396/138/413"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities12, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/428/13"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/28"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/0"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/138"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/278"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/301"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/321"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/337"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/354"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/367"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/380"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/1"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/428/28/13"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/28"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/28/44"), (some "441/144/170/396/138/398"), (some ⟨2014, 8, 15, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities14, .wholeStartAgrees, [⟨2014, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/44"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/44/0"), (some "441/145/5/396/138/415"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/44/138"), (some "441/145/5/396/138/415"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/44/321"), (some "441/145/5/396/138/415"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/44/278"), none, (some ⟨2014, 8, 15, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "395/142/138/428/44/301"), none, (some ⟨2014, 8, 15, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities2, .authorityUnreviewed, [], 1),
  (⟨(some "395/142/138/428/56"), (some "441/145/5/396/138/416"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/56"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/70"), (some "441/145/5/396/138/417"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities17, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/428/70"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/83"), (some "441/144/170/396/138/404"), (some ⟨2014, 8, 15, by decide +kernel⟩), (some [.wales]), .whole⟩, authorities18, .wholeStartAgrees, [⟨2014, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/83"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/96"), (some "441/145/5/396/138/420"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/96"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/108/0"), (some "395/142/138/428/177/0/393"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/108/138"), (some "441/145/5/396/138/421"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/123"), (some "441/145/5/396/138/424"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/123"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/139"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/428/139"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/428/164"), (some "395/142/138/428/177/0/398"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/428/177"), (some "395/142/138/428/177/0/400"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/428/189"), (some "395/142/138/428/177/0/403"), (some ⟨2012, 11, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2012, 11, 30, by decide +kernel⟩], 1),
  (⟨(some "395/142/138/427/0/422/0"), (some "441/145/5/396/138/405"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/0/422/138"), (some "441/145/5/396/138/414"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/0/422/0"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/0/422/138"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/380/301"), (some "441/148/330/396/138"), (some ⟨2018, 5, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/0"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/138"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/278"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/301"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/321"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/427/138/422/337"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/354"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/367"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨none, (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .targetUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/1"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/13"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/28"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/44"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/56"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/70"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/83"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/96"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "395/142/138/427/138/422/108"), (some "441/145/5/396/138/425"), (some ⟨2015, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/0"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/138"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/278"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/301"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/321"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/337"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/354"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/367"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/380"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/1"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1),
  (⟨(some "395/142/138/427/138/422/13"), (some "395/142/138/428/177/138"), none, (some [.england, .wales]), .qualified⟩, authorities2, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
