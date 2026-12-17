import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/456/240/0"), (some "462/156/391/453/256/440"), (some ⟨2018, 8, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/391/453/256/440", ⟨2018, 8, 22, by decide +kernel⟩, ⟨["461/154/219/456/240/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/391/453/293/431"), (some ⟨2018, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/391/453/293/431", ⟨2018, 11, 1, by decide +kernel⟩, ⟨["461/154/219/455/1/449/340", "461/154/219/456/240/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/346/453/42/429"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/346/453/80/427"), (some ⟨2018, 8, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/156/273/453/150/443"), (some ⟨2018, 3, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/456/240/0"), (some "462/154/50/453/150/451/452"), (some ⟨2016, 12, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/0"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/150"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/256"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/293"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/312"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/332"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/0/449/353"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/372"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/396"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/1"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/21"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/42"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/62"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/80"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/91"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/102"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/113"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/0/449/126"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/0/449/138"), (some "462/156/346/453/353/433"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/0"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/150"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/256"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/293"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/312"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/332"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/353"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/372"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/396"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/1"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/21"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/256/449/42"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/62"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/80"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/91"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/102"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/113"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/126"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/138"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/151"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/173"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/184"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/256/449/195"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/256/449/207"), (some "462/156/346/453/372/467"), (some ⟨2018, 6, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/332/450/0"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/450/150"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/450/256"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/449/0"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/449/150"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/449/256"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/332/449/293"), (some "462/156/53/453/150/434"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/53/453/150/434", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 28, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/353/449/0"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/353/449/150"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/353/449/256"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/353/449/293"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/353/449/312"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/353/449/332"), (some "462/155/73/453/150/458"), (some ⟨2017, 2, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/21"), (some "462/156/53/453/150/435"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/53/453/150/435", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/372/449/21", "461/154/219/455/372/449/42"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/42"), (some "462/156/53/453/150/435"), (some ⟨2018, 11, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/53/453/150/435", ⟨2018, 11, 28, by decide +kernel⟩, ⟨["461/154/219/455/372/449/21", "461/154/219/455/372/449/42"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/21"), (some "462/156/53/453/256/441"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/53/453/256/441", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/455/372"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/372/449/42"), (some "462/156/53/453/256/441"), (some ⟨2018, 12, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/53/453/256/441", ⟨2018, 12, 5, by decide +kernel⟩, ⟨["461/154/219/455/372"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/372/449/256"), (some "462/156/408/453/150/0/432"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/432", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/312"), (some "462/156/408/453/150/0/432"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/432", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/332"), (some "462/156/408/453/150/0/432"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/432", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/353"), (some "462/156/408/453/150/0/432"), (some ⟨2018, 8, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/156/408/453/150/0/432", ⟨2018, 8, 30, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/219/455/372/449/256"), (some "462/156/408/453/256/433/435"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/408/453/256/433/435", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/372/449/312"), (some "462/156/408/453/256/433/435"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/408/453/256/433/435", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/372/449/332"), (some "462/156/408/453/256/433/435"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/408/453/256/433/435", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/372/449/353"), (some "462/156/408/453/256/433/435"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/156/408/453/256/433/435", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/256", "461/154/219/455/372/449/312", "461/154/219/455/372/449/332", "461/154/219/455/372/449/353"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/219/455/372/449/207"), (some "462/156/408/453/256/433/436"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/256/433/436", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/207", "461/154/219/455/372/449/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 9, 26, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/372/449/234"), (some "462/156/408/453/256/433/436"), (some ⟨2018, 9, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/408/453/256/433/436", ⟨2018, 9, 26, by decide +kernel⟩, ⟨["461/154/219/455/372/449/207", "461/154/219/455/372/449/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 9, 26, by decide +kernel⟩], 1),
  (⟨(some "461/154/219/455/372/449/0"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/150"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/293"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/372"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/396"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/1"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/62"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/80"), (some "462/156/378/453/150"), (some ⟨2018, 7, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/219/455/372/449/0"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/150"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/293"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/372"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/396"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/1"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/62"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/80"), (some "462/156/346/453/332/427/435"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/91"), (some "462/156/346/453/332/427/436"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/102/0"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/102/150"), none, (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/219/455/372/449/113"), (some "462/156/346/453/332/427/438"), (some ⟨2018, 5, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
