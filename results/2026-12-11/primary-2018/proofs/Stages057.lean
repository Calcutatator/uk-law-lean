import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/286/548/539/365"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/376"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/387"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/398"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/404"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/405"), (some "557/142/186/545/252/500"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/549/252"), (some "557/142/186/545/135/494"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/32"), (some "557/142/186/545/135/500/520"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/64"), (some "557/142/186/545/135/500/520"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/76"), (some "557/142/186/545/135/500/520"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/208"), (some "557/142/186/545/135/500/521"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/197"), (some "557/142/186/545/135/500/521/522"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "556/139/286/548/539/275"), (some "557/142/186/545/135/500/522"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/319"), (some "557/142/186/545/135/500/522"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/353"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/376"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/387"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/398"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/404"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "556/139/286/548/539/405"), (some "557/142/186/545/135/500/523"), (some ⟨2020, 1, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 8 := by decide +kernel
