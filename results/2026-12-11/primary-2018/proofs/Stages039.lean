import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/460/539/460"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/460/539/479"), (some "557/139/430/545/135/0/503"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/0"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/135"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/252"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/364"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/412"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/479/539/426"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/0"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/135"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/252"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/364"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/1/539/412"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/426"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/440"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/460"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/1/539/479"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/0"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/135"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/252"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/364"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/412"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/426"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/440"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/18/539/460"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/479"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/1"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/18"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/32"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/47"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/18/539/64"), (some "557/139/430/545/135/0/506"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/0"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/135"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/252"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/364"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/412"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/32/539/426"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/440"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/460"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/479"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/1"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/18"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/32/539/32"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/47/539/0"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/47/539/135"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/47/539/252"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/0"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/135"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/64/539/252"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/364"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/412"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/426"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/440"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/460"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/479"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/64/539/1"), (some "557/139/430/545/135/0/509"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/0"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/135"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/252"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/364"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/76/539/412"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/426"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/440"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/460"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/479"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/1"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/18"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/32"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/47"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/64"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/76"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/89"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/76/539/102"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/113"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/76/539/124"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/0"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/135"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/252"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/364"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/412"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/426"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/440"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/460"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/89/539/479"), (some "557/139/430/545/135/0/512"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/32/548/113/539/0"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/135"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/252"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/364"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/412"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/426"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/113/539/440"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/155"), (some "557/140/69/545/135/494"), (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/172"), (some "557/140/69/545/135/500"), (some ⟨2019, 12, 2, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/0"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/135"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/32/548/124/539/252"), (some "557/139/430/545/135/0/515"), (some ⟨2018, 5, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
