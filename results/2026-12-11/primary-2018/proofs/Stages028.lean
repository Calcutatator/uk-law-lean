import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/548/252/539/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/426"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/252/539/440"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/0"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/135"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/252"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/364"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/426"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/440"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/460"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/364/539/479"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "555/139/479/548/364/539/1"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "555/139/479/548/412"), (some "557/140/491/498/135"), (some ⟨2019, 3, 1, by decide +kernel⟩), (some [.england]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/135/549/0"), (some "557/139/458/545/135"), (some ⟨2018, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/458/545/135", ⟨2018, 6, 30, by decide +kernel⟩, ⟨["556/139/135/549/0", "556/139/135/549/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/135/549/135"), (some "557/139/458/545/135"), (some ⟨2018, 6, 30, by decide +kernel⟩), none, .whole⟩, [⟨"557/139/458/545/135", ⟨2018, 6, 30, by decide +kernel⟩, ⟨["556/139/135/549/0", "556/139/135/549/135"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "556/139/252/549/64/0"), (some "557/139/486/545/135/494"), (some ⟨2018, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/549/64/135"), (some "557/139/486/545/135/494"), (some ⟨2018, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/549/64/252"), (some "557/139/486/545/135/500"), (some ⟨2018, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/0"), (some "557/139/486/545/252/494"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/135"), (some "557/139/486/545/252/494"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/412"), (some "557/139/486/545/252/494"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/426"), (some "557/139/486/545/252/494"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/252"), (some "557/139/486/545/252/500"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/252/548/364/539/364"), (some "557/139/486/545/252/500"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/440"), (some "557/139/486/545/252/500"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/460"), (some "557/139/486/545/252/500"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/364/539/479"), (some "557/139/486/545/252/500"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/135"), (some "557/139/486/545/364/494"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/252"), (some "557/139/486/545/364/494"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/364"), (some "557/139/486/545/364/500"), (some ⟨2019, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/412"), (some "557/139/486/545/364/503"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/426"), (some "557/139/486/545/364/503"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/440"), (some "557/139/486/545/364/506"), (some ⟨2018, 3, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/460"), (some "557/139/486/545/364/509"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/479"), (some "557/139/486/545/364/509"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/252/548/412/539/1"), (some "557/139/486/545/364/509"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/252/548/412/539/18"), (some "557/139/486/545/364/509"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/252"), (some "557/139/37/545/135/552"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/552", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/47/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/47/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/47/440"), (some "557/139/37/545/135/554"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/554", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/47/440"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/47/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/64/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/64/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/64/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/64/364"), (some "557/139/37/545/135/559"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/559", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/64/364"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/76"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "557/139/37/545/135/564"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/564", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/89/0", "556/139/412/549/89/135", "556/139/412/549/89/252", "556/139/412/549/89/426", "556/139/412/549/89/440"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "556/139/412/549/89/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/89/412"), (some "557/139/37/545/135/567"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/567", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/89/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/89/460"), (some "557/139/37/545/135/597"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/597", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/89/460"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/102/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/102/0"), (some "557/139/37/545/135/599"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/102/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/102/135"), (some "557/139/37/545/135/495"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/102/252"), (some "557/139/37/545/135/501"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/501", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/102/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/102/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/0"), (some "557/139/37/545/135/504"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/135"), (some "557/139/37/545/135/504"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/252"), (some "557/139/37/545/135/504"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/364"), (some "557/139/37/545/135/504"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/412"), (some "557/139/37/545/135/507"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/507", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/113/412"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/113/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/113/460"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/124"), (some "557/139/37/545/135/510"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/510", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/136"), (some "557/139/37/545/135/513"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/513", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/136"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 4),
  (⟨(some "556/139/412/549/153/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/153/135"), (some "557/139/37/545/135/516"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/153/426"), (some "557/139/37/545/135/519"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/519", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/153/426"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/164"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/175/0"), (some "557/139/37/545/135/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/521", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/175/0", "556/139/412/549/175/135", "556/139/412/549/175/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/175/135"), (some "557/139/37/545/135/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/521", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/175/0", "556/139/412/549/175/135", "556/139/412/549/175/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/175/252"), (some "557/139/37/545/135/521"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/521", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/175/0", "556/139/412/549/175/135", "556/139/412/549/175/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/175/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/175/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/175/426"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/175/440"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/412/549/186"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/197"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/208/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/208/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/208/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/208/252"), (some "557/139/37/545/135/526"), (some ⟨2018, 11, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"557/139/37/545/135/526", ⟨2018, 11, 26, by decide +kernel⟩, ⟨["556/139/412/549/208/252"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 11, 26, by decide +kernel⟩], 1),
  (⟨(some "556/139/412/549/219"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/230/0"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/230/135"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/230/252"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/230/364"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/412/549/230/412"), none, (some ⟨2021, 7, 29, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
