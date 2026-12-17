import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"351/142/261/319/204/318", ⟨2011, 4, 6, by decide +kernel⟩, ⟨["320/141/250/350/139", "320/141/250/350/160", "320/141/250/350/168", "320/141/250/350/173", "320/141/250/350/177", "320/141/250/350/181", "320/141/250/350/183", "320/141/250/350/186", "320/141/250/350/190", "320/141/250/350/198", "320/141/250/350/205", "320/141/250/350/210", "320/141/250/350/213", "320/141/250/350/216", "320/141/250/350/219", "320/141/250/350/222", "320/141/250/350/225", "320/141/250/350/227", "320/141/250/350/228", "320/141/250/350/230", "320/141/250/350/232", "320/141/250/350/234", "320/141/250/350/236", "320/141/250/350/238", "320/141/250/350/240", "320/141/250/350/243", "320/141/250/350/244", "320/141/250/350/245", "320/141/250/350/248", "320/141/250/350/249", "320/141/250/350/251", "320/141/250/350/252", "320/141/250/350/253", "320/141/250/350/254", "320/141/250/350/255", "320/141/250/350/256", "320/141/250/350/259", "320/141/250/350/260", "320/141/250/350/261", "320/141/250/350/263", "320/141/250/350/265", "320/141/250/350/266", "320/141/250/350/267", "320/141/250/350/269"], []⟩, (some [.scotland]), .whole⟩]
private def authorities1 : List StartAuthority := [⟨"351/141/174/319/138/321", ⟨2010, 7, 1, by decide +kernel⟩, ⟨["320/141/250/350/274", "320/141/250/350/275", "320/141/250/350/276", "320/141/250/350/279", "320/141/250/350/281", "320/141/250/350/282", "320/141/250/350/283", "320/141/250/350/285", "320/141/250/350/286", "320/141/250/350/287", "320/141/250/350/288", "320/141/250/350/290", "320/141/250/350/291", "320/141/250/350/294", "320/141/250/350/295", "320/141/250/350/296", "320/141/250/350/297", "320/141/250/350/299", "320/141/250/350/300", "320/141/250/350/301", "320/141/250/350/302", "320/141/250/350/304", "320/141/250/350/305", "320/141/250/350/307", "320/141/250/350/308", "320/141/250/350/309", "320/141/250/350/310", "320/141/250/350/311", "320/141/250/350/312", "320/141/250/350/313", "320/141/250/350/314", "320/141/250/350/316", "320/141/250/350/317", "320/141/250/350/2", "320/141/250/350/3", "320/141/250/350/4", "320/141/250/350/5", "320/141/250/350/6", "320/141/250/350/7"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"351/141/211/319/204", ⟨2010, 9, 30, by decide +kernel⟩, ⟨["320/141/264/350/0", "320/141/264/350/138", "320/141/264/350/204", "320/141/264/350/231", "320/141/264/350/250", "320/141/264/350/264", "320/141/264/350/293"], []⟩, (some [.scotland]), .whole⟩]
private def authorities3 : List StartAuthority := [⟨"351/141/211/319/231", ⟨2010, 10, 3, by decide +kernel⟩, ⟨["320/141/264/350/278"], []⟩, (some [.scotland]), .whole⟩]
private def authorities4 : List StartAuthority := [⟨"351/141/211/319/264", ⟨2010, 11, 15, by decide +kernel⟩, ⟨["320/141/264/344/138", "320/141/264/350/306", "320/141/264/350/1", "320/141/264/350/14", "320/141/264/350/30", "320/141/264/350/43"], []⟩, (some [.scotland]), .remainder⟩]
private def authorities5 : List StartAuthority := [⟨"351/141/211/319/250", ⟨2010, 9, 7, by decide +kernel⟩, ⟨["320/141/264/350/43"], []⟩, (some [.scotland]), .whole⟩,
  ⟨"351/141/211/319/250", ⟨2010, 9, 7, by decide +kernel⟩, ⟨["320/141/264/350/306/138", "320/141/264/350/14"], []⟩, (some [.scotland]), .qualified⟩]
private def authorities6 : List StartAuthority := []
private def authorities7 : List StartAuthority := [⟨"351/142/189/319/138/318", ⟨2011, 8, 15, by decide +kernel⟩, ⟨["320/141/293/350/204"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/227"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/228"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/230"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/232"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/234"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/236"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/238"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/240"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/243"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/244"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/245"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/248"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/249"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/251"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/252"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/253"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/254"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/255"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/256"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/259"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/260"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/261"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/263"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/265"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/266"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/267"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/269"), (some "351/142/261/319/204/318"), (some ⟨2011, 4, 6, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities0, .wholeStartAgrees, [⟨2011, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/274"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/275"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/276"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/279"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/281"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/282"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/283"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/285"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/286"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/287"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/288"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/290"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/291"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/294"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/295"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/296"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/297"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/299"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/300"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/301"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/302"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/250/350/304"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/305"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/307"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/308"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/309"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/310"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/311"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/312"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/313"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/250/350/314"), (some "351/141/174/319/138/321"), (some ⟨2010, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2010, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "320/141/264/350/0"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/138"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/264/350/204"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/231"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/250"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/264"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/278"), (some "351/141/211/319/231"), (some ⟨2010, 10, 3, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/293"), (some "351/141/211/319/204"), (some ⟨2010, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/306/0"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/306/204"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/306/138"), (some "351/141/211/319/250"), (some ⟨2010, 9, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/306/138"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/1"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/14"), (some "351/141/211/319/250"), (some ⟨2010, 9, 7, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities5, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/264/350/14"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/30"), (some "351/141/211/319/264"), (some ⟨2010, 11, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "320/141/264/350/43"), (some "351/141/211/319/250"), (some ⟨2010, 9, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities5, .wholeStartAgrees, [⟨2010, 9, 7, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/0"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/138"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/204"), (some "351/142/189/319/138/318"), (some ⟨2011, 8, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities7, .wholeStartAgrees, [⟨2011, 8, 15, by decide +kernel⟩], 1),
  (⟨(some "320/141/293/350/231"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/250"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/264"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/278"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/293"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/306"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "320/141/293/350/1"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/14"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/30"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/43"), none, (some ⟨2011, 1, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/43"), none, (some ⟨2011, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/55"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/68"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/82"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/96"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/112"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/125"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1),
  (⟨(some "320/141/293/350/139"), none, (some ⟨2010, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities6, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
