import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"435/143/84/396/138/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/354/428/295", "434/142/354/428/297", "434/142/354/428/298"], ["434/142/354/428/295/337"]⟩, (some [.england]), .remainder⟩,
  ⟨"435/143/84/396/138/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/354/428/0", "434/142/354/428/138", "434/142/354/428/278", "434/142/354/428/301", "434/142/354/428/321", "434/142/354/428/337", "434/142/354/428/354", "434/142/354/428/380", "434/142/354/428/1", "434/142/354/428/13", "434/142/354/428/28", "434/142/354/428/44", "434/142/354/428/56", "434/142/354/428/83", "434/142/354/428/96", "434/142/354/428/108", "434/142/354/428/123", "434/142/354/428/177", "434/142/354/428/189", "434/142/354/428/201", "434/142/354/428/214", "434/142/354/428/229", "434/142/354/428/241", "434/142/354/428/253", "434/142/354/428/264", "434/142/354/428/279", "434/142/354/428/285", "434/142/354/428/287", "434/142/354/428/290", "434/142/354/428/293", "434/142/354/428/299", "434/142/354/428/302", "434/142/354/428/305", "434/142/354/428/308", "434/142/354/428/311", "434/142/354/428/314", "434/142/354/428/315", "434/142/354/428/319", "434/142/354/428/320", "434/142/354/428/322", "434/142/354/428/324", "434/142/354/428/326", "434/142/354/428/327", "434/142/354/428/328", "434/142/354/428/329/0", "434/142/354/428/331", "434/142/354/428/332", "434/142/354/428/333", "434/142/354/428/338", "434/142/354/428/341", "434/142/354/428/357", "434/142/354/428/358", "434/142/354/428/359/0", "434/142/354/428/359/138", "434/142/354/428/359/278", "434/142/354/428/359/301", "434/142/354/428/359/321", "434/142/354/428/359/337", "434/142/354/428/361", "434/142/354/428/362", "434/142/354/428/363", "434/142/354/428/368", "434/142/354/428/7/138/404", "434/142/354/428/67", "434/142/354/428/72", "434/142/354/428/73", "434/142/354/428/74", "434/142/354/428/80", "434/142/354/428/85", "434/142/354/428/86", "434/142/354/428/87/278", "434/142/354/428/87/301", "434/142/354/428/87/321", "434/142/354/428/87/337", "434/142/354/428/93", "434/142/354/428/110", "434/142/354/428/112", "434/142/354/428/113", "434/142/354/428/115", "434/142/354/428/117", "434/142/354/428/118", "434/142/354/428/119", "434/142/354/428/120", "434/142/354/428/121", "434/142/354/428/124", "434/142/354/428/127", "434/142/354/428/128", "434/142/354/428/129", "434/142/354/428/131", "434/142/354/428/132", "434/142/354/428/134", "434/142/354/428/135", "434/142/354/428/136", "434/142/354/428/137", "434/142/354/428/140", "434/142/354/428/150", "434/142/354/428/156", "434/142/354/428/157", "434/142/354/428/158", "434/142/354/428/159", "434/142/354/428/160", "434/142/354/428/192", "434/142/354/428/194", "434/142/354/428/195", "434/142/354/428/196", "434/142/354/428/197", "434/142/354/428/198", "434/142/354/428/199", "434/142/354/428/200", "434/142/354/428/202", "434/142/354/428/203", "434/142/354/428/205", "434/142/354/428/206", "434/142/354/428/207", "434/142/354/428/208", "434/142/354/428/209", "434/142/354/428/211", "434/142/354/428/212", "434/142/354/428/213", "434/142/354/428/215", "434/142/354/428/216", "434/142/354/428/218", "434/142/354/428/220", "434/142/354/428/223", "434/142/354/428/224", "434/142/354/428/225", "434/142/354/428/226", "434/142/354/428/227", "434/142/354/428/228", "434/142/354/428/230", "434/142/354/428/231", "434/142/354/428/232", "434/142/354/428/233", "434/142/354/428/234", "434/142/354/428/235", "434/142/354/428/237", "434/142/354/428/238", "434/142/354/428/239", "434/142/354/428/240", "434/142/354/428/242", "434/142/354/428/243", "434/142/354/428/244", "434/142/354/428/245", "434/142/354/428/246", "434/142/354/428/247", "434/142/354/428/248", "434/142/354/428/249", "434/142/354/428/254", "434/142/354/428/256", "434/142/354/428/258", "434/142/354/428/259", "434/142/354/428/260", "434/142/354/428/261", "434/142/354/428/262/278", "434/142/354/428/265", "434/142/354/428/268", "434/142/354/428/269", "434/142/354/428/273", "434/142/354/428/274", "434/142/354/428/280", "434/142/354/428/281", "434/142/354/428/282"], ["434/142/354/428/72/354", "434/142/354/428/124/380"]⟩, none, .remainder⟩,
  ⟨"435/143/84/396/138/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/354/427/0", "434/142/354/427/138", "434/142/354/427/278", "434/142/354/427/301", "434/142/354/427/321", "434/142/354/427/354", "434/142/354/427/380", "434/142/354/427/44", "434/142/354/427/83", "434/142/354/427/96", "434/142/354/427/108", "434/142/354/427/123", "434/142/354/427/177", "434/142/354/427/189", "434/142/354/427/139/423/278", "434/142/354/427/139/422/380", "434/142/354/427/139/422/1", "434/142/354/427/139/422/13", "434/142/354/427/139/422/28"], ["434/142/354/427/321/422/76", "434/142/354/427/321/422/80/398", "434/142/354/427/321/422/80/400", "434/142/354/427/321/422/82/398", "434/142/354/427/321/422/87", "434/142/354/427/321/422/89", "434/142/354/427/44/422/1"]⟩, none, .remainder⟩,
  ⟨"435/143/84/396/138/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/354/427/164/422/138/138", "434/142/354/427/164/422/138/278/403", "434/142/354/427/164/422/138/278/406", "434/142/354/427/164/422/138/278/408", "434/142/354/427/164/422/138/278/413", "434/142/354/427/164/422/138/301", "434/142/354/427/164/422/278", "434/142/354/427/164/422/301/393", "434/142/354/427/164/422/301/400", "434/142/354/427/164/422/354", "434/142/354/427/164/422/13", "434/142/354/427/164/422/44", "434/142/354/427/164/422/56", "434/142/354/427/164/422/70", "434/142/354/427/164/422/83", "434/142/354/427/164/422/96", "434/142/354/427/164/422/177", "434/142/354/427/164/422/189", "434/142/354/427/164/422/201", "434/142/354/427/164/422/214", "434/142/354/427/164/422/229", "434/142/354/427/164/422/241", "434/142/354/427/164/422/253", "434/142/354/427/164/422/264", "434/142/354/427/164/422/279", "434/142/354/427/164/422/285", "434/142/354/427/164/422/287", "434/142/354/427/164/422/293", "434/142/354/427/164/422/295", "434/142/354/427/164/422/297", "434/142/354/427/164/422/298", "434/142/354/427/164/422/299", "434/142/354/427/164/422/300", "434/142/354/427/164/422/302", "434/142/354/427/164/422/305", "434/142/354/427/164/422/306", "434/142/354/427/164/422/308/138/393/408", "434/142/354/427/164/422/308/138/393/409", "434/142/354/427/164/422/308/138/405"], []⟩, none, .remainder⟩,
  ⟨"435/143/84/396/138/138", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["434/142/354/428/7/301/398", "434/142/354/428/23", "434/142/354/428/24/0", "434/142/354/428/24/138", "434/142/354/428/24/278", "434/142/354/428/25", "434/142/354/428/27", "434/142/354/428/87/0", "434/142/354/428/329/138", "434/142/354/428/71/321", "434/142/354/428/275", "434/142/354/427/321/422/76", "434/142/354/427/164/422/0", "434/142/354/427/164/422/321", "434/142/354/427/164/422/28", "434/142/354/427/164/422/308/0"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/302"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/305"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/306"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/308"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/309/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/311"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/314"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/315"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/319"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/320"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/322"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/324"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/326"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/327"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/328"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/329"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/331"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/332"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/333"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/336"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/338"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/339"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/341"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/342"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/344"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/345"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/347"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/349"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/351/393"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/351/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/353"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/355"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/356"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/357"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/358"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/359/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/361/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/361/400"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/361/403"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/361/404"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/362/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/362/400"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/363"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/365"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/366"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/368"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/369"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/370"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/371"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/372"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/373"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/375"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/377"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/378"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/379"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/381"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/382"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/383"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/384"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/385"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/386"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/388"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/389"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/391/393"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/391/400"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/2/398"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/2/400"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/3"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/4"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/6"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/7"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/8"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/9"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/10"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/11"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/12"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/14"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/15"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/16"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/18"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/20"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/22"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/23"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/24"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/354/427/321/422/25"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/27"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/29"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/31"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/32"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/33"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/34"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/36"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/38"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/39"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/40"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "434/142/354/427/321/422/42"), (some "435/143/84/396/138/138"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
