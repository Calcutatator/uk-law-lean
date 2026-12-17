import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"429/143/288/396/321", ⟨2015, 9, 28, by decide +kernel⟩, ⟨["397/142/380/428/358"], []⟩, none, .whole⟩]
private def authorities2 : List StartAuthority := [⟨"429/143/288/396/301", ⟨2014, 3, 6, by decide +kernel⟩, ⟨["397/142/380/428/365/0", "397/142/380/428/365/138", "397/142/380/428/365/278", "397/142/380/428/365/301"], []⟩, none, .whole⟩]
private def authorities3 : List StartAuthority := [⟨"419/145/159/396/138", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["418/142/278/428/367"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities4 : List StartAuthority := [⟨"419/142/194/396/138/138/393", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/138"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities5 : List StartAuthority := [⟨"419/142/194/396/138/138/398", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/278/0", "418/142/278/428/278/138", "418/142/278/428/278/278", "418/142/278/428/278/301", "418/142/278/428/278/380", "418/142/278/428/278/1"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"419/142/194/396/138/138/400", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/278/321", "418/142/278/428/278/354"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"419/142/194/396/138/138/413", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/278/337", "418/142/278/428/278/367"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"419/142/235/396/138/0/393", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/321"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"419/142/235/396/138/138/393", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/337"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"419/142/235/396/138/0/398", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/354"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities11 : List StartAuthority := [⟨"419/142/194/396/138/138/403", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/380"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities12 : List StartAuthority := [⟨"419/142/235/396/138/0/400", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/28"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"419/142/194/396/138/0/398", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/44"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"419/142/194/396/138/0/400", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/56"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities15 : List StartAuthority := [⟨"419/142/235/396/138/0/403", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/70"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"419/142/235/396/138/0/404", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/83"], []⟩, (some [.northernIreland]), .remainder⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/241/278/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/241/278/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/253/278/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/253/278/393"), (some "429/143/288/396/278/398"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/264"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/279"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/285"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/287"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/290"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/293"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/295"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/297"), (some "429/143/288/396/138/400"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/298"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/299"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/300"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/302"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/305"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/306"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/308"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/309"), (some "429/143/288/396/278/400"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/311"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/314"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/315"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/319"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/320"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/322"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/324"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/326"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/327"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/328"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/329"), (some "429/143/288/396/138/403"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "429/143/288/396/278/403"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/380/428/331/278/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/331/278/400"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/331/278/393"), (some "429/143/288/396/278/403"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/331/278/400"), (some "429/143/288/396/278/403"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/332"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/333"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/336"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/338"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/339"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/341"), (some "429/143/288/396/138/404"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/342/393"), (some "429/143/288/396/278/404"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/342/398"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/342/398"), (some "429/143/288/396/278/404"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "429/143/288/396/278/404"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/380/428/344/138/393"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/344/138/393"), (some "429/143/288/396/278/404"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/345"), (some "429/143/288/396/138/405"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/347"), (some "429/143/288/396/138/405"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨none, (some "429/143/288/396/278/405"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "397/142/380/428/349/0/398"), none, (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/349/0/398"), (some "429/143/288/396/278/405"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/351"), (some "429/143/288/396/138/406"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/353"), (some "429/143/288/396/278/406"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/355"), (some "429/143/288/396/138/407"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/356"), (some "429/143/288/396/138/407"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/357"), (some "429/143/288/396/138/407"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/358"), (some "429/143/288/396/321"), (some ⟨2015, 9, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2015, 9, 28, by decide +kernel⟩], 1),
  (⟨(some "397/142/380/428/359"), (some "429/143/288/396/138/408"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/428/361"), (some "429/143/288/396/138/408"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/362"), (some "429/143/288/396/138/408"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/363"), (some "429/143/288/396/278/407"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/365/0"), (some "429/143/288/396/301"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 3, 6, by decide +kernel⟩], 1),
  (⟨(some "397/142/380/428/365/138"), (some "429/143/288/396/301"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 3, 6, by decide +kernel⟩], 1),
  (⟨(some "397/142/380/428/365/278"), (some "429/143/288/396/301"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 3, 6, by decide +kernel⟩], 1),
  (⟨(some "397/142/380/428/365/301"), (some "429/143/288/396/301"), (some ⟨2014, 3, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2014, 3, 6, by decide +kernel⟩], 1),
  (⟨(some "397/142/380/428/365/321"), (some "429/143/288/396/138/413"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/365/337"), (some "429/143/288/396/138/413"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/366"), (some "429/143/288/396/138/392"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/366"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/428/368"), (some "429/143/288/396/138/414"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "397/142/380/427/422/278/138"), (some "429/143/288/396/138/392"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/278/278"), (some "429/143/288/396/138/392"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/278/301"), (some "429/143/288/396/138/392"), (some ⟨2013, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/0"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/138"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/278/0"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/278/321"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "397/142/380/427/422/278/337"), (some "429/143/288/396/278/408"), (some ⟨2014, 2, 21, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "418/142/278/428/367"), (some "419/145/159/396/138"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities3, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/138"), (some "419/142/194/396/138/138/393"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨none, (some "419/142/194/396/138/138/398"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .targetUnresolved, [], 1),
  (⟨(some "418/142/278/428/278/321"), (some "419/142/194/396/138/138/400"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/428/278/337"), (some "419/142/194/396/138/138/413"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/428/278/367"), (some "419/142/194/396/138/138/413"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/428/278/354"), (some "419/142/194/396/138/138/400"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/428/321"), (some "419/142/235/396/138/0/393"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities8, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/337"), (some "419/142/235/396/138/138/393"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/354"), (some "419/142/235/396/138/0/398"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities10, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/380"), (some "419/142/194/396/138/138/403"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities11, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/28"), (some "419/142/235/396/138/0/400"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities12, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/44"), (some "419/142/194/396/138/0/398"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities13, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/56"), (some "419/142/194/396/138/0/400"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities14, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/70"), (some "419/142/235/396/138/0/403"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities15, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/83"), (some "419/142/235/396/138/0/404"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities16, .remainderStartAgrees, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
