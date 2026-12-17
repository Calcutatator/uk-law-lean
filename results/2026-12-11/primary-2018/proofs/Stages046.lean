import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/47/548/0/539/286"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/0/539/297"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/0/539/308"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/0/539/319"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/0/539/331"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/0/539/342"), (some "557/139/35/545/135/509"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/509", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/548/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/135/539/0"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/135"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/252"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/364"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/412"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/426"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/47/548/135/539/440"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/460"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/479"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/1"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/18"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/32"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/47"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/64"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/76"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/89"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/102"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/113"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/47/548/135/539/124"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/136"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/153"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/164"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/175"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/135/539/186"), (some "557/142/81/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/460/364"), (some "557/143/431/545/135/500"), (some ⟨2021, 5, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/143/431/545/135/500", ⟨2021, 5, 27, by decide +kernel⟩, ⟨["556/139/47/548/252/539/460/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 5, 27, by decide +kernel⟩], 1),
  (⟨(some "556/139/47/548/252/539/479"), (some "557/142/81/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/1"), (some "557/142/81/545/252/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/0"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/135"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/252"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/47/548/252/539/364"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/412"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/426"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/440"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/460/0"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/460/135"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/548/252/539/460/252"), (some "557/139/35/545/135/512"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/47/549/0"), (some "557/139/35/545/135/494"), (some ⟨2018, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/35/545/135/494", ⟨2018, 11, 22, by decide +kernel⟩, ⟨["556/139/47/549/0", "556/139/47/549/135", "556/139/47/549/252", "556/139/47/549/364", "556/139/47/549/412", "556/139/47/549/426", "556/139/47/549/440", "556/139/47/549/460", "556/139/47/549/479", "556/139/47/549/1", "556/139/47/549/18", "556/139/47/549/32", "556/139/47/549/47", "556/139/47/549/64", "556/139/47/549/76", "556/139/47/549/89", "556/139/47/549/102", "556/139/47/549/113", "556/139/47/549/124", "556/139/47/549/136", "556/139/47/549/153", "556/139/47/549/164", "556/139/47/549/175", "556/139/47/549/186", "556/139/47/549/197", "556/139/47/549/208", "556/139/47/549/219", "556/139/47/549/230", "556/139/47/549/241", "556/139/47/549/253", "556/139/47/549/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 22, by decide +kernel⟩], 1),
  (⟨(some "556/139/64/549/18"), (some "557/145/407/545/135/494"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/145/407/545/135/494", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["556/139/64/549/18"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "556/139/64/549/32"), (some "557/145/407/545/135/500"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/145/407/545/135/500", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["556/139/64/549/32"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "556/139/64/549/47"), (some "557/145/407/545/135/503"), (some ⟨2024, 4, 30, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"557/145/407/545/135/503", ⟨2024, 4, 30, by decide +kernel⟩, ⟨["556/139/64/549/47"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .wholeStartAgrees, [⟨2024, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "556/139/76/549/0/135"), (some "557/139/15/545/135/494"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/494", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/549/0/135", "556/139/76/549/0/252", "556/139/76/549/0/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 26, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/76/549/0/252"), (some "557/139/15/545/135/494"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/494", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/549/0/135", "556/139/76/549/0/252", "556/139/76/549/0/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/76/549/0/364"), (some "557/139/15/545/135/494"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/494", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/549/0/135", "556/139/76/549/0/252", "556/139/76/549/0/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/76/549/0/412"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/549/0/412"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/549/135"), (some "557/139/15/545/135/503"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/503", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/549/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/76/549/364"), (some "557/139/15/545/135/506"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/506", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/549/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/76/548/539/135"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/364"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/426"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/440"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/460"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/18"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/76/548/539/32"), (some "557/142/83/545/135/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/76/548/539/0"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/548/539/252"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/548/539/412"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/548/539/479"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/548/539/1"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/548/539/47"), (some "557/139/15/545/135/500"), (some ⟨2018, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/15/545/135/500", ⟨2018, 10, 26, by decide +kernel⟩, ⟨["556/139/76/548/539/0", "556/139/76/548/539/252", "556/139/76/548/539/412", "556/139/76/548/539/479", "556/139/76/548/539/1", "556/139/76/548/539/47", "556/139/76/549/0/412"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/76/549/0/0"), (some "557/142/83/545/135/494"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/142/93/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "556/139/89/549/412/426"), (some "557/142/93/545/252/506"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/412/426"), (some "557/139/462/545/252/494"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/549/426/0"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/135"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/252"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/364"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/412"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/426"), (some "557/142/93/545/252/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/426/440"), (some "557/139/462/545/252/500"), (some ⟨2018, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/0"), (some "557/142/449/545/135/494"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/426"), (some "557/142/449/545/135/494"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/135"), (some "557/142/93/545/252/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/252"), (some "557/142/93/545/252/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/135"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/89/549/440/252"), none, (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/364"), (some "557/142/93/545/252/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/440/412"), (some "557/142/93/545/252/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/0"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/252"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/412"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/135"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/364"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/426"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/440"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/460"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/89/549/32/32"), (some "557/142/93/545/252/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
