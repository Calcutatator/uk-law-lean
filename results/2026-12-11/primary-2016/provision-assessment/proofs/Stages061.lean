import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/151/455/150/449/21"), (some "462/154/402/453/150/429"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/402/453/150/429", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["461/154/151/450/256", "461/154/151/456/354", "461/154/151/456/355", "461/154/151/456/359", "461/154/151/456/360", "461/154/151/456/362", "461/154/151/456/363", "461/154/151/455/150"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/151/455/150/449/42"), (some "462/154/402/453/150/429"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/402/453/150/429", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["461/154/151/450/256", "461/154/151/456/354", "461/154/151/456/355", "461/154/151/456/359", "461/154/151/456/360", "461/154/151/456/362", "461/154/151/456/363", "461/154/151/455/150"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/151/455/150/449/62"), (some "462/154/402/453/150/429"), (some ⟨2016, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/402/453/150/429", ⟨2016, 10, 1, by decide +kernel⟩, ⟨["461/154/151/450/256", "461/154/151/456/354", "461/154/151/456/355", "461/154/151/456/359", "461/154/151/456/360", "461/154/151/456/362", "461/154/151/456/363", "461/154/151/455/150"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/151/456/0/0"), (some "462/154/334/453/256/422"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/0/150"), (some "462/154/334/453/256/422"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/0/256"), (some "462/154/334/453/256/422"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/256"), (some "462/154/334/453/256/427"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/293"), (some "462/154/334/453/256/429"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/312"), (some "462/154/334/453/256/430"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/62"), (some "462/154/334/453/256/431"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/80"), (some "462/154/334/453/256/432"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/368"), (some "462/154/334/453/256/433"), (some ⟨2016, 7, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/151/456/0/293"), (some "462/154/334/453/150/422"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/150/150"), (some "462/154/334/453/150/427"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/150/256"), (some "462/154/334/453/150/427"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/150/293"), (some "462/154/334/453/150/427"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/150/312"), (some "462/154/334/453/150/427"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/150/332"), (some "462/154/334/453/150/427"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/347/256"), (some "462/154/334/453/150/429"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/151/456/347/293"), (some "462/154/334/453/150/429"), (some ⟨2016, 5, 24, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/256"), (some "462/157/414/453/150/0/422"), (some ⟨2019, 5, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/256"), (some "462/157/414/453/150/0/427"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/293"), (some "462/157/414/453/150/0/422"), (some ⟨2019, 5, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/293"), (some "462/157/414/453/150/0/427"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/173/456/312"), (some "462/157/414/453/150/0/422"), (some ⟨2019, 5, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/312"), (some "462/157/414/453/150/0/427"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/332"), (some "462/157/414/453/150/150"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/157/414/453/150/150", ⟨2019, 7, 1, by decide +kernel⟩, ⟨["461/154/173/456/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 7, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/173/456/150"), (some "462/156/392/453/150/422"), (some ⟨2018, 7, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/150"), (some "462/156/392/453/150/427"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/91"), (some "462/155/26/453/150"), (some ⟨2017, 11, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/26/453/150", ⟨2017, 11, 21, by decide +kernel⟩, ⟨["461/154/173/456/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 11, 21, by decide +kernel⟩], 1),
  (⟨(some "461/154/173/456/353"), (some "462/163/8/453/150/0"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/372"), (some "462/163/8/453/150/0"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/396"), (some "462/163/8/453/150/0"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/1"), (some "462/163/8/453/150/150"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/163/8/453/150/150", ⟨2024, 10, 16, by decide +kernel⟩, ⟨["461/154/173/456/1", "461/154/173/456/21"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "461/154/173/456/1"), (some "462/163/323/453/150/422"), (some ⟨2024, 4, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/21"), (some "462/163/8/453/150/150"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"462/163/8/453/150/150", ⟨2024, 10, 16, by decide +kernel⟩, ⟨["461/154/173/456/1", "461/154/173/456/21"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/173/456/21"), (some "462/163/323/453/150/427"), (some ⟨2024, 4, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/173/456/42"), (some "462/163/8/453/150/0"), (some ⟨2024, 10, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/396"), (some "462/154/361/453/312"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/1"), (some "462/154/361/453/312"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/21"), (some "462/154/361/453/312"), (some ⟨2016, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/42"), (some "462/154/361/453/256/422"), (some ⟨2016, 7, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/62"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/80/0"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/80/150"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/80/256"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/80/293"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/80/256"), (some "462/155/13/453/150/422"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/80/293"), (some "462/155/13/453/150/422"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/91"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/102"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/113"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/126"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/138"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/151"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/173"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/184"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/184/456/195/372"), (some "462/155/13/453/150/427"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/13/453/150/427", ⟨2017, 11, 3, by decide +kernel⟩, ⟨["461/154/184/456/195/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 11, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/207"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/219"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/234"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/234"), none, (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/238"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/247"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/250"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/257"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/262"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/263"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/268"), (some "462/155/13/453/150/429"), (some ⟨2017, 11, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/13/453/150/429", ⟨2017, 11, 3, by decide +kernel⟩, ⟨["461/154/184/456/268"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 11, 3, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/272"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/275"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/278"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/280"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/284"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/289"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/294"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/294"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/295"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/295"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/296"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/296"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/300"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/300"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/184/456/302"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/302"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/303"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/303"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/305"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/305"), (some "462/155/249/453/293/422"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/308/0"), (some "462/155/249/453/293/429"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/249/453/293/429", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/308/0", "461/154/184/456/308/150", "461/154/184/456/311", "461/154/184/456/313", "461/154/184/456/315", "461/154/184/456/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/308/150"), (some "462/155/249/453/293/429"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/249/453/293/429", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/308/0", "461/154/184/456/308/150", "461/154/184/456/311", "461/154/184/456/313", "461/154/184/456/315", "461/154/184/456/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 6, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/308/256"), (some "462/155/249/453/256/422"), (some ⟨2017, 3, 10, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/249/453/256/422", ⟨2017, 3, 10, by decide +kernel⟩, ⟨["461/154/184/456/308/256"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "461/154/184/456/310"), (some "462/156/290/453/150/422"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/310"), (some "462/155/249/453/293/427"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/184/456/311"), (some "462/155/249/453/293/429"), (some ⟨2017, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/155/249/453/293/429", ⟨2017, 4, 6, by decide +kernel⟩, ⟨["461/154/184/456/308/0", "461/154/184/456/308/150", "461/154/184/456/311", "461/154/184/456/313", "461/154/184/456/315", "461/154/184/456/316"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 4, 6, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
