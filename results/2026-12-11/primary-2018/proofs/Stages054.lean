import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/479/539/252"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/364"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/412"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/426"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/440"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/460"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/479"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/549/0"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/0"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/135"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/252"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/364"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/186/548/539/412"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/426"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/440"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/460"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/479"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/1"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/18"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/32"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/47"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/64"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/76"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/89"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/186/548/539/102"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/113"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/124"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/136"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/153"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/164"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/175"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/186"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/197"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/208"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/219"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/230"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/186/548/539/241"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/253"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/264"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/275"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/286"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/297"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/308"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/319"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/331"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/342"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/353"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/365"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/186/548/539/376"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/387"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/398"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/404"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/405"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/406"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/408"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/410"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/411"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/413"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/415"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/416"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/186/548/539/417"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/418"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/419"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/186/548/539/420"), (some "557/142/405/545/135"), (some ⟨2020, 1, 18, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/219/549/32"), (some "557/144/481/545/135"), (some ⟨2022, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/144/481/545/135", ⟨2022, 8, 18, by decide +kernel⟩, ⟨["556/139/219/549/32"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 8, 18, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/0"), (some "557/143/60/545/135/494"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/494", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/135"), (some "557/143/60/545/135/500"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/500", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/252"), (some "557/143/60/545/135/503"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/503", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/364"), (some "557/143/60/545/135/506"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/506", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/412"), (some "557/143/60/545/135/509"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/509", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨none, (some "557/143/60/545/135/512"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "556/139/219/549/479/494"), (some "557/143/60/545/135/515"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/219/549/479/500"), (some "557/143/60/545/135/515"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/219/549/479/503"), (some "557/143/60/545/135/515"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/219/549/479/506"), (some "557/143/60/545/135/515"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/219/549/1"), (some "557/143/60/545/135/518"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/518", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨none, (some "557/143/60/545/135/520"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/520", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/18"], []⟩, none, .remainder⟩], .targetUnresolved, [], 1),
  (⟨(some "556/139/219/549/47"), (some "557/143/60/545/135/525"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/525", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/47"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/76"), (some "557/143/60/545/135/527"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/143/60/545/135/527", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["556/139/219/549/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "556/139/219/549/18/252"), (some "557/140/61/545/135"), (some ⟨2019, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"557/140/61/545/135", ⟨2019, 10, 28, by decide +kernel⟩, ⟨["556/139/219/549/18/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "556/139/241/549/135"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/252"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/364"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/412"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/241/549/426"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/440"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/460"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/479"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/0"), (some "557/143/130/545/252"), (some ⟨2021, 5, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/252"), (some "557/143/130/545/135/494"), (some ⟨2021, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/412"), (some "557/143/130/545/135/500"), (some ⟨2021, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/426"), (some "557/143/130/545/135/503"), (some ⟨2021, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/460"), (some "557/143/130/545/135/506"), (some ⟨2021, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/241/549/479"), (some "557/143/130/545/135/509"), (some ⟨2021, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/0"), (some "557/144/239/545/135"), (some ⟨2022, 6, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/253/549/32"), (some "557/144/239/545/252/494"), (some ⟨2022, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
