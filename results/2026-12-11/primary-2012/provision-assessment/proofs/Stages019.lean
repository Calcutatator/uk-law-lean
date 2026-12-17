import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"435/142/35/396/138/138", ⟨2012, 6, 6, by decide +kernel⟩, ⟨["434/142/321/428/32", "434/142/321/428/33", "434/142/321/428/36"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"435/142/376/396/138/278/403", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/45"], []⟩, none, .remainder⟩]
private def authorities3 : List StartAuthority := [⟨"435/142/376/396/138/278/404", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/46"], []⟩, none, .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"435/142/376/396/138/278/405", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/48"], []⟩, none, .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"435/142/91/396/138", ⟨2012, 7, 2, by decide +kernel⟩, ⟨["434/142/321/428/49/337"], []⟩, none, .whole⟩]
private def authorities6 : List StartAuthority := [⟨"435/142/376/396/138/278/406", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/60"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"435/142/376/396/138/278/407", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/62"], []⟩, none, .whole⟩]
private def authorities8 : List StartAuthority := [⟨"435/142/376/396/138/278/408", ⟨2012, 5, 8, by decide +kernel⟩, ⟨["434/142/321/428/66"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/24/0"), (some "435/143/296/396/337/301/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/24/0"), (some "435/143/296/396/337/321"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/24/138"), (some "435/143/296/396/337/301/393"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/24/278"), (some "435/143/296/396/337/321"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/25/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/25/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "435/143/296/396/337/301/398"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 2),
  (⟨(some "434/142/321/428/27"), (some "435/143/296/396/337/301/400"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/0"), (some "435/143/106/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/0"), (some "435/143/106/396/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/138"), (some "435/143/106/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/138"), (some "435/143/106/396/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/29/278"), (some "435/143/106/396/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/321"), (some "435/143/106/396/138"), (some ⟨2013, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/29/301"), (some "435/143/106/396/138"), (some ⟨2013, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/32"), (some "435/142/35/396/138/138"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/33"), (some "435/142/35/396/138/138"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/36"), (some "435/142/35/396/138/138"), (some ⟨2012, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/40"), (some "435/142/376/396/138/0/403"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/42"), (some "435/142/376/396/138/0/404"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/45"), (some "435/142/376/396/138/0/405"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/45"), (some "435/142/376/396/138/278/403"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/46"), (some "435/142/376/396/138/0/406"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/46"), (some "435/142/376/396/138/278/404"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "435/142/376/396/138/278/405"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities4, .targetUnresolved, [], 1),
  (⟨(some "434/142/321/428/48/367"), (some "435/142/376/396/138/0/407"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/49/0"), (some "435/142/376/396/138/0/408"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/49/138"), (some "435/142/376/396/138/0/408"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/49/278"), (some "435/142/376/396/138/0/408"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/49/301"), (some "435/142/376/396/138/0/408"), (some ⟨2012, 3, 20, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/49/337"), (some "435/142/91/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "434/142/321/428/52"), (some "435/143/272/396/337"), (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/53"), (some "435/144/88/396/301"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/55"), (some "435/144/163/396/337"), (some ⟨2014, 2, 4, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/57"), (some "435/143/272/396/337"), (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/58"), (some "435/143/272/396/337"), (some ⟨2013, 11, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/428/60"), (some "435/142/376/396/138/278/406"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/62"), (some "435/142/376/396/138/278/407"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/66"), (some "435/142/376/396/138/278/408"), (some ⟨2012, 5, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities8, .wholeStartAgrees, [⟨2012, 5, 8, by decide +kernel⟩], 1),
  (⟨(some "434/142/321/428/67"), (some "435/148/64/396/138"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/0/422/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/0/422/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/0/422/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/0/422/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/0/422/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/344"), (some "435/149/298/396/278"), (some ⟨2019, 5, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/0"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/138"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/138/422/287"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/290"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/293"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/295"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/298"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/299"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/300"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/302"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/305"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/306"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/326"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/327"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/138/422/328"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/329"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/345"), (some "435/143/390/396/278/0/398/408"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/278"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/301"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/367"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/1"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/13"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/28"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/44"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/56"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/70"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/138/422/83"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/96"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/108"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/123"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/139"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/164"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/177"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/189"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/214"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/241"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/253"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/264"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/138/422/279"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/285"), (some "435/143/390/396/278/0/398/409"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/308"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/309"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/311"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/315"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/320"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/322/0"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/322/138"), (some "435/143/390/396/278/0/398/410"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/138/422/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
