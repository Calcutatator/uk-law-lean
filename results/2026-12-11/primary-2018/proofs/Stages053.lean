import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/376"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/387"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/398"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/404"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/405"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/406"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/408"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/410"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/411"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/413"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/415"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/416"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/417"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/418"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/419"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/420"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/421"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/422"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/425"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/427"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/428"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/429"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/432"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/433"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/434"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/435"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/437"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/438"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/439"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/441"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/442"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/445"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/448"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/449"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/451"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/452"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/454"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/456"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/457"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/461"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/463"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/465"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/466"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/467"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/468"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/469"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/470"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/471"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/472"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/480"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/482"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/484"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/485"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/487"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/488"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/489"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/490"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/491"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/493"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/2"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/4"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/5"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/7"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/9"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/11"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/12"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/13"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/16"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/17"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/19"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/20"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/21"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/22"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/23"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/24"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/25"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/26"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/27"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/30"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/33"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/34"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/36"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/38"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/39"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/164/548/460/539/42"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/43"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/44"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/45"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/46"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/48"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/49"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/50"), (some "557/142/96/545/364/500"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/0"), (some "557/139/58/545/135"), (some ⟨2018, 12, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/460/539/64"), (some "557/139/58/545/135"), (some ⟨2018, 12, 16, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/0"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/164/548/479/539/135"), (some "557/142/96/545/364/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
