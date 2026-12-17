import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/353/456/262"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/456/263"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/372/0"), (some "462/154/291/453/256"), (some ⟨2016, 3, 18, by decide +kernel⟩), none, .remainder⟩, [⟨"462/154/291/453/256", ⟨2016, 3, 18, by decide +kernel⟩, ⟨["461/154/353/455/150/449/372/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/353/455/150/449/0"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/150"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/256"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/293"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/312"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/353"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/353/455/150/449/372/150"), (some "462/154/291/453/293"), (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/256"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/293"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/372/456/312"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/332"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/353"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/372"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/396"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/1"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/455/449/0"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/455/449/150"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/455/449/256"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/455/449/293"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/0"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/372/456/150"), (some "462/155/283/453/150"), (some ⟨2017, 4, 6, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/1/456/0/0"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/150"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/256"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/293"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/312"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/332"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/353"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/372"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/0/396"), (some "462/160/356/453/256/422"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/456/150"), (some "462/160/356/453/256/427"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"462/160/356/453/256/427", ⟨2021, 6, 17, by decide +kernel⟩, ⟨["461/154/1/456/150"], []⟩, (some [.england, .wales]), .whole⟩], .wholeStartAgrees, [⟨2021, 6, 17, by decide +kernel⟩], 1),
  (⟨(some "461/154/1/455/0/449/0"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/150"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/1/455/0/449/256"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 2),
  (⟨(some "461/154/1/455/0/449/312"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/332"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/353"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/372"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/396"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/1"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/21"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/42"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/62"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/91"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/1/455/0/449/102"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/1/455/0/449/113"), (some "462/160/356/453/256/429"), (some ⟨2021, 6, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/62"), (some "462/154/33/453/150"), (some ⟨2016, 11, 30, by decide +kernel⟩), none, .qualified⟩, [⟨"462/154/33/453/150", ⟨2016, 11, 30, by decide +kernel⟩, ⟨["461/154/21/456/62"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/21/456/151"), (some "462/154/37/453/150/422"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/37/453/150/422", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/21/456/151"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/21/456/173"), (some "462/154/37/453/150/427"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/37/453/150/427", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/21/456/173"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/21/456/184/0"), (some "462/155/304/453/150/422/435"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/184/0"), (some "462/154/364/453/256/422/435"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/184/150"), (some "462/155/304/453/150/422/436"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/184/293"), (some "462/155/304/453/150/422/436"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/184/256"), (some "462/154/364/453/256/422/436"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/0"), (some "462/155/304/453/150/427/435"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/0"), (some "462/154/364/453/256/427/435"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/21/456/195/150"), (some "462/155/304/453/150/427/436"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/293"), (some "462/155/304/453/150/427/436"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/256"), (some "462/154/364/453/256/427/436"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/312"), (some "462/155/304/453/150/427/437"), (some ⟨2017, 5, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/195/312"), (some "462/155/304/453/256"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/207"), (some "462/154/364/453/256/429"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/219"), (some "462/154/364/453/293"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/364/453/293", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/21/456/219"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/21/456/234"), (some "462/154/364/453/256/430"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/238"), (some "462/156/72/453/150"), (some ⟨2019, 2, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/156/72/453/150", ⟨2019, 2, 8, by decide +kernel⟩, ⟨["461/154/21/456/238"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 2, 8, by decide +kernel⟩], 1),
  (⟨(some "461/154/21/456/247"), (some "462/154/364/453/256/431"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/250"), (some "462/154/364/453/256/432"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/257"), (some "462/154/364/453/256/433"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/21/456/262"), (some "462/154/364/453/256/434"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/263"), (some "462/154/364/453/256/435"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/268"), (some "462/154/364/453/256/440"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/272"), (some "462/154/364/453/256/441"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/275"), (some "462/154/364/453/256/442"), (some ⟨2016, 9, 5, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/308"), (some "462/156/106/453/150/422"), (some ⟨2018, 2, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/310"), (some "462/156/106/453/150/427"), (some ⟨2018, 2, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/311"), (some "462/155/31/453/150"), (some ⟨2017, 11, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/155/31/453/150", ⟨2017, 11, 29, by decide +kernel⟩, ⟨["461/154/21/456/311"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 11, 29, by decide +kernel⟩], 1),
  (⟨(some "461/154/21/456/327"), (some "462/155/31/453/256/422"), (some ⟨2017, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/327"), (some "462/155/31/453/293"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/328"), (some "462/155/31/453/256/427"), (some ⟨2017, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/328"), (some "462/155/31/453/312/422"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/21/456/333"), (some "462/155/31/453/256/429"), (some ⟨2017, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/333"), (some "462/155/31/453/312/427"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/340"), (some "462/155/258/453/256"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/345"), (some "462/154/364/453/150"), (some ⟨2016, 8, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/364/453/150", ⟨2016, 8, 18, by decide +kernel⟩, ⟨["461/154/21/456/345"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 8, 18, by decide +kernel⟩], 1),
  (⟨(some "461/154/21/456/348"), (some "462/154/37/453/150/429"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/37/453/150/429", ⟨2017, 4, 1, by decide +kernel⟩, ⟨["461/154/21/456/348"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/21/456/256"), (some "462/155/336/453/150/0/422"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/293"), (some "462/155/336/453/150/0/427"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/312"), (some "462/155/336/453/150/0/429"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/332"), (some "462/155/336/453/150/0/430"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/353"), (some "462/155/336/453/150/0/431"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/372"), (some "462/155/336/453/150/0/432"), (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/21/456/396"), none, (some ⟨2017, 5, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
