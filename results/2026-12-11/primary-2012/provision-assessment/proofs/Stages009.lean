import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"419/142/235/396/138/138/398", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/96"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"419/142/235/396/138/138/400", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/108"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"419/143/371/396/138", ⟨2013, 3, 27, by decide +kernel⟩, ⟨["418/142/278/428/177"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"419/142/194/396/138/138/414", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/177"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"419/142/194/396/138/138/406", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/201"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"419/144/156/396/138", ⟨2014, 7, 24, by decide +kernel⟩, ⟨["418/142/278/428/241"], []⟩, none, .whole⟩]
private def authorities7 : List StartAuthority := [⟨"419/142/194/396/138/138/407", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/287"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities8 : List StartAuthority := [⟨"419/142/235/396/138/0/405", ⟨2012, 6, 30, by decide +kernel⟩, ⟨["418/142/278/428/290"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities9 : List StartAuthority := [⟨"419/142/194/396/138/138/408", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/290/138"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"419/142/194/396/138/138/413/408", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/138/422/0"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"419/142/194/396/138/138/413/409", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/138/422/278/0"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"419/142/194/396/138/138/413/410", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/138/422/278/354", "418/142/278/427/138/422/278/367"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities13 : List StartAuthority := [⟨"419/142/194/396/138/138/413/411", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/138/422/301/393", "418/142/278/427/138/422/301/403"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities14 : List StartAuthority := [⟨"419/143/371/396/138/398/408", ⟨2013, 3, 27, by decide +kernel⟩, ⟨["418/142/278/427/301/422/0"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities15 : List StartAuthority := [⟨"419/143/371/396/138/398/409", ⟨2013, 3, 27, by decide +kernel⟩, ⟨["418/142/278/427/301/422/164", "418/142/278/427/301/422/177", "418/142/278/427/301/422/189", "418/142/278/427/301/422/201", "418/142/278/427/301/422/214", "418/142/278/427/301/422/229", "418/142/278/427/301/422/241", "418/142/278/427/301/422/253"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities16 : List StartAuthority := [⟨"419/143/371/396/138/398/410", ⟨2013, 3, 27, by decide +kernel⟩, ⟨["418/142/278/427/301/422/264", "418/142/278/427/301/422/279", "418/142/278/427/301/422/285", "418/142/278/427/301/422/287", "418/142/278/427/301/422/290", "418/142/278/427/301/422/293", "418/142/278/427/301/422/295", "418/142/278/427/301/422/297"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities17 : List StartAuthority := [⟨"419/142/235/396/138/278/393/409", ⟨2012, 7, 2, by decide +kernel⟩, ⟨["418/142/278/427/301/422/321", "418/142/278/427/301/422/337", "418/142/278/427/301/422/380"], []⟩, (some [.northernIreland]), .qualified⟩,
  ⟨"419/142/235/396/138/278/393/409", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["418/142/278/427/301/422/321", "418/142/278/427/301/422/337", "418/142/278/427/301/422/380"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities18 : List StartAuthority := [⟨"419/142/235/396/138/278/393/410", ⟨2012, 7, 2, by decide +kernel⟩, ⟨["418/142/278/427/301/422/56"], []⟩, (some [.northernIreland]), .qualified⟩,
  ⟨"419/142/235/396/138/278/393/410", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["418/142/278/427/301/422/56"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"419/142/235/396/138/301/393/409", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["418/142/278/427/301/422/138", "418/142/278/427/301/422/278", "418/142/278/427/301/422/301", "418/142/278/427/301/422/354", "418/142/278/427/301/422/367", "418/142/278/427/301/422/1", "418/142/278/427/301/422/13", "418/142/278/427/301/422/28", "418/142/278/427/301/422/44"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"419/142/235/396/138/301/393/410", ⟨2012, 7, 23, by decide +kernel⟩, ⟨["418/142/278/427/301/422/70", "418/142/278/427/301/422/83"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities21 : List StartAuthority := [⟨"419/142/194/396/138/138/414/408", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/301/422/0"], []⟩, (some [.northernIreland]), .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"419/142/194/396/138/138/414/409", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/301/422/96"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities23 : List StartAuthority := [⟨"419/142/194/396/138/138/414/410", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/301/422/108"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"419/142/194/396/138/138/414/411", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/301/422/123", "418/142/278/427/301/422/139"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities25 : List StartAuthority := [⟨"419/142/194/396/138/138/414/436", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/427/301/422/298"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities26 : List StartAuthority := [⟨"419/142/194/396/138/0/393", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/1"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities27 : List StartAuthority := [⟨"419/142/194/396/138/138/404", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/139"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities28 : List StartAuthority := [⟨"419/142/194/396/138/138/405", ⟨2012, 6, 7, by decide +kernel⟩, ⟨["418/142/278/428/164"], []⟩, (some [.northernIreland]), .whole⟩]
private def authorities29 : List StartAuthority := [⟨"419/142/310/396/138", ⟨2013, 1, 1, by decide +kernel⟩, ⟨["418/142/321/428/0", "418/142/321/428/138"], []⟩, (some [.northernIreland]), .remainder⟩]
private def authorities30 : List StartAuthority := [⟨"435/142/168/396/138", ⟨2012, 10, 1, by decide +kernel⟩, ⟨["434/142/138"], []⟩, none, .whole⟩]
private def authorities31 : List StartAuthority := [⟨"435/142/286/396/138", ⟨2013, 1, 31, by decide +kernel⟩, ⟨["434/142/278/428/0", "434/142/278/428/138"], []⟩, none, .whole⟩]
private def authorities32 : List StartAuthority := [⟨"435/142/61/396/138", ⟨2012, 7, 2, by decide +kernel⟩, ⟨["434/142/301"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/428/96"), (some "419/142/235/396/138/138/398"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2012, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/108"), (some "419/142/235/396/138/138/400"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2012, 6, 30, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/177"), (some "419/143/371/396/138"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities2, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/177"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "418/142/278/428/177"), none, (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "418/142/278/428/177"), (some "419/142/194/396/138/138/414"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/428/201"), (some "419/142/194/396/138/138/406"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/241"), (some "419/144/156/396/138"), (some ⟨2014, 7, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities6, .wholeStartAgrees, [⟨2014, 7, 24, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/287"), (some "419/142/194/396/138/138/407"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/290/0"), (some "419/142/235/396/138/0/405"), (some ⟨2012, 6, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities8, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/290/138"), (some "419/142/194/396/138/138/408"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/138/422/0"), (some "419/142/194/396/138/138/413/408"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities10, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/427/138/422/278/0"), (some "419/142/194/396/138/138/413/409"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/138/422/278/354"), (some "419/142/194/396/138/138/413/410"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/138/422/278/367"), (some "419/142/194/396/138/138/413/410"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities12, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨none, (some "419/142/194/396/138/138/413/411"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities13, .targetUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/0"), (some "419/143/371/396/138/398/408"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities14, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/427/301/422/164"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/177"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/189"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/201"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/214"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/229"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/241"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/427/301/422/253"), (some "419/143/371/396/138/398/409"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities15, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/264"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/279"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/285"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/287"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/290"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/293"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/295"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/297"), (some "419/143/371/396/138/398/410"), (some ⟨2013, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities16, .wholeStartAgrees, [⟨2013, 3, 27, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/0"), none, (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "418/142/278/427/301/422/0"), none, (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "418/142/278/427/301/422/321"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/427/301/422/321"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/337"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/337"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/380"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/380"), (some "419/142/235/396/138/278/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/56"), (some "419/142/235/396/138/278/393/410"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/56"), (some "419/142/235/396/138/278/393/410"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/138"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/278"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/301"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/354"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/367"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/427/301/422/1"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/13"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/28"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/44"), (some "419/142/235/396/138/301/393/409"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities19, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/70"), (some "419/142/235/396/138/301/393/410"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/83"), (some "419/142/235/396/138/301/393/410"), (some ⟨2012, 7, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 7, 23, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/0"), (some "419/142/194/396/138/138/414/408"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "418/142/278/427/301/422/96"), (some "419/142/194/396/138/138/414/409"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities22, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/108"), (some "419/142/194/396/138/138/414/410"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/123"), (some "419/142/194/396/138/138/414/411"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/139"), (some "419/142/194/396/138/138/414/411"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities24, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/427/301/422/298"), (some "419/142/194/396/138/138/414/436"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities25, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "418/142/278/428/1"), (some "419/142/194/396/138/0/393"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities26, .remainderStartAgrees, [], 1),
  (⟨(some "418/142/278/428/139"), (some "419/142/194/396/138/138/404"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities27, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/278/428/164"), (some "419/142/194/396/138/138/405"), (some ⟨2012, 6, 7, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, authorities28, .wholeStartAgrees, [⟨2012, 6, 7, by decide +kernel⟩], 1),
  (⟨(some "418/142/321/428/0"), (some "419/142/310/396/138"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities29, .remainderStartAgrees, [], 1),
  (⟨none, (some "419/142/310/396/138"), (some ⟨2013, 1, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, authorities29, .targetUnresolved, [], 1),
  (⟨(some "433/142/0/428/0"), (some "432/143/0/396/138"), (some ⟨2013, 6, 1, by decide +kernel⟩), (some [.england]), .whole⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/138/428/0"), (some "435/142/168/396/138"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "434/142/138/428/138"), (some "435/142/168/396/138"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "434/142/138/428/278"), (some "435/142/168/396/138"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "434/142/138/428/301"), (some "435/142/168/396/138"), (some ⟨2012, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "434/142/278/428/0"), (some "435/142/286/396/138"), (some ⟨2013, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2013, 1, 31, by decide +kernel⟩], 1),
  (⟨(some "434/142/278/428/138"), (some "435/142/286/396/138"), (some ⟨2013, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities31, .wholeStartAgrees, [⟨2013, 1, 31, by decide +kernel⟩], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/301/428/0"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/428/138"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/428/278"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/428/301"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/0"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/138"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/278"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/301"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/321"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/337"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/354"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/367"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/301/427/422/380"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/1"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/13"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "434/142/301/427/422/28"), (some "435/142/61/396/138"), (some ⟨2012, 7, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨none, (some "435/154/21/396/301"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .targetUnresolved, [], 1),
  (⟨(some "434/142/321/428/290/0/400"), (some "435/154/21/396/321"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/311"), (some "435/142/35/396/138/337/393"), (some ⟨2012, 10, 14, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/0"), (some "435/142/35/396/138/337/398"), (some ⟨2012, 10, 14, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/314/278"), (some "435/142/35/396/138/337/398"), (some ⟨2012, 10, 14, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/428/319"), (some "435/142/35/396/138/337/400"), (some ⟨2012, 10, 14, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/177"), (some "435/154/21/396/301"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/278/422/189"), (some "435/154/21/396/301"), (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
