import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/332/449/91"), (some "462/154/9/453/312/440"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/440", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/332/449/102"), (some "462/154/9/453/312/440"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/440", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/332/449/113"), (some "462/154/9/453/312/440"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/440", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/332/449/126"), (some "462/154/9/453/312/440"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/440", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/332"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/353/449/0"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/150"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/256"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/293"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/312"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/332"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/353"), (some "462/155/403/453/150/427"), (some ⟨2017, 10, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/353/449/0"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/353/449/150"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/353/449/256"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/353/449/293"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/353/449/312"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/353/449/332"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/353/449/353"), (some "462/154/9/453/150/430"), (some ⟨2016, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"462/154/9/453/150/430", ⟨2016, 11, 1, by decide +kernel⟩, ⟨["461/154/138/455/353"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/372/449/0"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/372/449/150"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/372/449/256"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/372/449/293"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/372/449/312"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/372/449/332"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/372/449/353"), (some "462/154/9/453/312/441"), (some ⟨2016, 12, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"462/154/9/453/312/441", ⟨2016, 12, 1, by decide +kernel⟩, ⟨["461/154/138/455/372"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "461/154/138/455/396"), (some "462/154/335/453/256/463"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/463", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/396"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, none, (some ⟨2022, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/138/455/1/449/353"), none, (some ⟨2022, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/372"), none, (some ⟨2022, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/219"), none, (some ⟨2022, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "462/160/406/453/150/427"), (some ⟨2021, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "461/154/138/455/1/449/353"), (some "462/160/406/453/150/427"), (some ⟨2021, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/372"), (some "462/160/406/453/150/427"), (some ⟨2021, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/219"), (some "462/160/406/453/150/427"), (some ⟨2021, 8, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/372"), (some "462/155/52/453/150/429"), none, none, .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "461/154/138/455/1/449/0"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/1/449/150/0"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/150/293"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/150/21"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/256"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/293"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/312"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/332"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/396"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/1"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/21"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/42"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/62"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/1/449/80"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/91"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/102"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/113"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/126"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/138"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/151"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/173"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/184"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/195"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/207"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/219"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/1/449/234"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/238"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/247"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/250"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/257"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/262"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/263"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/268"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/272"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/275"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/278"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/280"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/1/449/284"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/289"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/294"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/295"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/296"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/1/449/300"), (some "462/155/52/453/150/429"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/21/449/0"), (some "462/155/52/453/150/430/435"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/21/449/305"), (some "462/155/52/453/150/430/436"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/138/455/80/449/0"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/150"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/256"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/293"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/138/455/80/449/312"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/332"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/353"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/80/449/372"), (some "462/154/335/453/150/430"), (some ⟨2016, 5, 31, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/150/430", ⟨2016, 5, 31, by decide +kernel⟩, ⟨["461/154/138/455/80"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/0"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/150"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/256"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/293"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/312"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/332"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/353"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "461/154/138/455/91/449/372"), (some "462/154/335/453/256/467"), (some ⟨2016, 7, 12, by decide +kernel⟩), none, .whole⟩, [⟨"462/154/335/453/256/467", ⟨2016, 7, 12, by decide +kernel⟩, ⟨["461/154/138/455/91"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
