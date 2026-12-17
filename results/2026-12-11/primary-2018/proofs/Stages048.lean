import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/426"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/440"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/479"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/47"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/64"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/76"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/89"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/102"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/124"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/153"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/494"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/500"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/164/503"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/506"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/509"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/175"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/186"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/197"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/208"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/219"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/230"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/241"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/253"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/308"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/330"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/331"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/342"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/353"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/0"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/135"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/387"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/405"), (some "557/142/93/545/252/533"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/440"), (some "557/142/449/545/135/503/520"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/460"), (some "557/142/449/545/135/503/520"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/1"), (some "557/142/449/545/135/503/521"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/18"), (some "557/142/449/545/135/503/521"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/32"), (some "557/142/449/545/135/503/521"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/252"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/364"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/412"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/426"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/440"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/460"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/1"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/18"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/32"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/252"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/364"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/376/412"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/426"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/440"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/460"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/376/479"), (some "557/140/363/545/135/494"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/113"), (some "557/139/462/545/252/515/520"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/136"), (some "557/139/462/545/252/515/521"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/506"), (some "557/139/462/545/252/515/522"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/164/509"), (some "557/139/462/545/252/515/523"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/264"), (some "557/139/462/545/252/515/559"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/275"), (some "557/139/462/545/252/515/559"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/286"), (some "557/139/462/545/252/515/559"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/548/460/539/297"), (some "557/139/462/545/252/515/559"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/319"), (some "557/139/462/545/252/515/560"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/460/539/365"), (some "557/139/462/545/252/518"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/479"), (some "557/142/93/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/479"), (some "557/142/93/545/252/536"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/479"), (some "557/139/462/545/252/520"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/548/479"), (some "557/139/462/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/0"), (some "557/140/31/545/135"), (some ⟨2019, 8, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/135"), (some "557/142/93/545/252/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/252"), (some "557/142/93/545/252/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/364"), (some "557/142/93/545/252/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89"), (some "556/142/135/549/135/18/500"), (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/113/549/18"), (some "557/144/424/545/252"), (some ⟨2022, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/144/424/545/252", ⟨2022, 5, 27, by decide +kernel⟩, ⟨["556/139/113/549/18"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2022, 5, 27, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/0"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/135"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/252"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/364"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/412"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/426"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/440"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/460"), (some "557/143/360/545/252/494"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/494", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/0", "556/139/113/549/135", "556/139/113/549/252", "556/139/113/549/364", "556/139/113/549/412", "556/139/113/549/426", "556/139/113/549/440", "556/139/113/549/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/479"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/1"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/47"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/113/549/64"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/76"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/89"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/102"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/113"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/124"), (some "557/143/360/545/252/500"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/360/545/252/500", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/479", "556/139/113/549/1", "556/139/113/549/47", "556/139/113/549/64", "556/139/113/549/76", "556/139/113/549/89", "556/139/113/549/102", "556/139/113/549/113", "556/139/113/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/549/136/0"), (some "557/143/360/545/252/503"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/143/360/545/252/503", ⟨2021, 4, 21, by decide +kernel⟩, ⟨["556/139/113/549/136/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 4, 21, by decide +kernel⟩], 1),
  (⟨(some "556/139/113/548/539/0"), (some "557/143/360/545/252/506"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/113/548/539/135"), (some "557/143/360/545/252/506"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/113/548/539/252"), (some "557/143/360/545/252/506"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/113/548/539/364"), (some "557/143/360/545/252/506"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/113/548/539/412"), (some "557/143/360/545/252/506"), (some ⟨2021, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
