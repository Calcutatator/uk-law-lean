import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/138"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/151"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/173"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184"), (some "462/157/28/453/150/150"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/150"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/256"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/353"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/396"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/42"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/91"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/102"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/113"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/138"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/151"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/173"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184"), (some "462/157/28/453/150/256"), (some ⟨2019, 8, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/150"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/256"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/353"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/396"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/42"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/91"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/102"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/113"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/138"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/151"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/173"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184"), (some "462/157/28/453/150/293"), (some ⟨2019, 12, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/150"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/256"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/353"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/396"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/42"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/91"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/102"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/113"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/126"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/138"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/151"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/173"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/184"), (some "462/157/28/453/150/312"), (some ⟨2020, 12, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/0"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/150"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/150"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/256"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/256"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/293"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/312"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/332"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/353"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/353"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/372"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "461/154/80/455/293/449/396"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/396"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/1"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/21"), none, (some ⟨2019, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/42"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/42"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/62"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), none, (some ⟨2018, 9, 13, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "461/154/80/455/293/449/80"), none, (some ⟨2018, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
