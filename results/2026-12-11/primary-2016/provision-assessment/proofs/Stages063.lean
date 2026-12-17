import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/125"), (some "462/154/361/453/256/434"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/127"), (some "462/156/221/453/293/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/422", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/127"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/128"), (some "462/157/298/453/256"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/128"), (some "462/156/221/453/293/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/129"), (some "462/154/361/453/256/435"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/130"), (some "462/155/249/453/293/440"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/130"), (some "462/155/363/453/256/435/440"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/130"), (some "462/154/412/453/150/427"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/131"), (some "462/155/363/453/256/430"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/430", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/131", "461/154/184/456/132"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/132"), (some "462/155/363/453/256/430"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/430", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/131", "461/154/184/456/132"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/133"), (some "462/155/363/453/256/431"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/431", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/133", "461/154/184/456/135", "461/154/184/456/136", "461/154/184/456/137"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/135"), (some "462/155/363/453/256/431"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/431", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/133", "461/154/184/456/135", "461/154/184/456/136", "461/154/184/456/137"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/136"), (some "462/155/363/453/256/431"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/431", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/133", "461/154/184/456/135", "461/154/184/456/136", "461/154/184/456/137"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/137"), (some "462/155/363/453/256/431"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/431", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/133", "461/154/184/456/135", "461/154/184/456/136", "461/154/184/456/137"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/139"), (some "462/154/361/453/256/440"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/140"), (some "462/155/363/453/256/432"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/432", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/140"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/141"), (some "462/156/221/453/293/429"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/156/221/453/293/429", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/141"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/142"), (some "462/156/221/453/293/430"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/430", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/142"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/143"), (some "462/156/221/453/293/431"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/431", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/144"), (some "462/156/221/453/293/432"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/432", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/144"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "462/156/221/453/293/433"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/184/456/146/256"), (some "462/155/249/453/293/441"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/147"), (some "462/156/221/453/293/434"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/434", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/148"), (some "462/156/221/453/293/435"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/156/221/453/293/435", ⟨2018, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/148"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/149/0"), (some "462/155/363/453/256/433"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/433", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/149/0", "461/154/184/455/113"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/149/150"), (some "462/155/363/453/256/441"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"462/155/363/453/256/441", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/455/126/449/0", "461/154/184/455/126/449/150", "461/154/184/455/126/449/256", "461/154/184/455/126/449/293", "461/154/184/455/126/449/312", "461/154/184/455/126/449/332", "461/154/184/455/126/449/353", "461/154/184/455/126/449/372", "461/154/184/455/126/449/396", "461/154/184/456/149/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/456/152"), (some "462/155/363/453/256/434"), (some ⟨2017, 2, 3, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/363/453/256/434", ⟨2017, 2, 3, by decide +kernel⟩, ⟨["461/154/184/456/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/153"), (some "462/154/361/453/256/441"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/158"), (some "462/154/361/453/256/442"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/166"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/167"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/168"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/169"), (some "462/154/361/453/256/443"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/0"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/150"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/256"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/0/449/293"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/312"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/332"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/353"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/372"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/396"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/1"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/0/449/21"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/0"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/150"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/256"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/293"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/150/449/312"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/332"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/353"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/372"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/396"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/1"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/21"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/150/449/42"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/0"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/150"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/256"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/293"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/256/449/312/0"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/312/150"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/332"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/353"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/372"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/1"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/21"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/42"), (some "462/156/290/453/150/427"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/256/449/312/256"), (some "462/155/13/453/150/430"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/13/453/150/430", ⟨2017, 11, 3, by decide +kernel⟩, ⟨["461/154/184/455/256/449/312/256", "461/154/184/456/234"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/256/449/396"), (some "462/155/13/453/150/431"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/13/453/150/431", ⟨2017, 11, 3, by decide +kernel⟩, ⟨["461/154/184/455/256/449/396", "461/154/184/456/234"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/184/455/293/449/0"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/150"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/293/449/256"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/293"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/312"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/332"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/353"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/372"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/396"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/1"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/21"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/42"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/62"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/80"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/455/293/449/91"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/102"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/113"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/126"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/138"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/151"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/173"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/184"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/195"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/207"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/219"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/455/293/449/234"), (some "462/155/363/453/293"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
